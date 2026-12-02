import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/local_date.dart';
import '../../domain/reminder_planner.dart';
import '../../features/onboarding/data/profile_repository.dart';
import '../db/app_database.dart';
import '../db/providers.dart';
import '../l10n/gen/app_localizations.dart';
import '../router/routes.dart';
import '../state/app_state.dart';
import 'notification_service.dart';

/// Route requested by a tapped notification; the app navigates to it.
final pendingNotificationRoute = ValueNotifier<String?>(null);

final customRemindersProvider = StreamProvider<List<ReminderRow>>(
  (ref) => ref.watch(reminderRepositoryProvider).watchReminders(),
);

final reminderPreferencesProvider = Provider<ReminderPreferences>((ref) {
  final s = ref.watch(currentSettingsProvider);
  return ReminderPreferences(
    quietStartMinutes: int.tryParse(s[SettingKeys.quietStart] ?? '') ?? 21 * 60,
    quietEndMinutes: int.tryParse(s[SettingKeys.quietEnd] ?? '') ?? 7 * 60,
    dailyCap: (int.tryParse(s[SettingKeys.dailyCap] ?? '') ?? 3).clamp(1, 3),
    wellnessEnabled: s[SettingKeys.wellnessReminders] != 'false',
  );
});

/// Whether the user consented to reminders.
final remindersConsentProvider = Provider<bool>((ref) {
  final consent = ref.watch(consentProvider).value;
  return consent != null &&
      ProfileRepository.purposesOf(consent).contains(ConsentPurpose.reminders);
});

/// Extra candidates contributed by other modules (vaccines, warning follow-ups).
final extraReminderCandidatesProvider = Provider<List<ReminderCandidate>>(
  (ref) => const [],
);

ReminderChannel channelForPriority(String priority) => switch (priority) {
  'critical' => ReminderChannel.critical,
  'low' => ReminderChannel.wellness,
  _ => ReminderChannel.care,
};

final reminderCandidatesProvider = Provider<List<ReminderCandidate>>((ref) {
  final today = ref.watch(todayProvider);
  final visits = ref.watch(ancVisitsProvider).value ?? const [];
  final custom = ref.watch(customRemindersProvider).value ?? const [];
  return [
    for (final v in visits)
      if (v.completedDate == null && !v.scheduledDate.isBefore(today))
        visitReminder(
          visitId: v.id,
          date: v.scheduledDate,
          route: Routes.anc,
          label: v.type,
        ),
    for (final r in custom)
      if (r.status == 'pending')
        ReminderCandidate(
          key: 'custom:${r.id}',
          kind: r.kind == 'warning_followup'
              ? ReminderKind.warningFollowUp
              : ReminderKind.custom,
          channel: channelForPriority(r.priority),
          at: r.snoozedUntil ?? r.dueAt,
          route: r.kind == 'warning_followup'
              ? Routes.warningSigns
              : Routes.reminders,
          refId: r.id,
          label: r.note,
        ),
    ...wellnessCheckIns(from: today, route: Routes.wellness),
    ...ref.watch(extraReminderCandidatesProvider),
  ];
});

final notificationPlanProvider = Provider<List<PlannedNotification>>((ref) {
  if (!ref.watch(remindersConsentProvider)) return const [];
  return planNotifications(
    ref.watch(reminderCandidatesProvider),
    now: ref.watch(clockProvider).now(),
    prefs: ref.watch(reminderPreferencesProvider),
    digestRoute: Routes.reminders,
  );
});

/// Localised notification text for [p].
NotificationText notificationText(
  AppLocalizations l10n,
  PlannedNotification p,
  String Function(String code) label,
) {
  if (p.isDigest) {
    return NotificationText(
      l10n.notifDigestTitle(p.items.length),
      p.items.map((i) => _itemLine(l10n, i, label)).join('\n'),
    );
  }
  final i = p.items.single;
  return switch (i.kind) {
    ReminderKind.ancVisit => NotificationText(
      l10n.notifVisitTitle,
      l10n.notifVisitBody(label(i.label ?? 'anc')),
    ),
    ReminderKind.vaccineDue => NotificationText(
      l10n.notifVaccineDueTitle,
      l10n.notifVaccineDueBody(label(i.label ?? '')),
    ),
    ReminderKind.vaccineOverdue => NotificationText(
      l10n.notifVaccineOverdueTitle,
      l10n.notifVaccineOverdueBody(label(i.label ?? '')),
    ),
    ReminderKind.wellness => NotificationText(
      l10n.notifWellnessTitle,
      l10n.notifWellnessBody,
    ),
    ReminderKind.custom => NotificationText(
      l10n.notifCustomTitle,
      i.label ?? '',
    ),
    ReminderKind.warningFollowUp => NotificationText(
      l10n.notifWarningTitle,
      l10n.notifWarningBody,
    ),
  };
}

String _itemLine(
  AppLocalizations l10n,
  ReminderCandidate i,
  String Function(String) label,
) => switch (i.kind) {
  ReminderKind.ancVisit => l10n.notifVisitBody(label(i.label ?? 'anc')),
  ReminderKind.vaccineDue => l10n.notifVaccineDueBody(label(i.label ?? '')),
  ReminderKind.vaccineOverdue => l10n.notifVaccineOverdueBody(
    label(i.label ?? ''),
  ),
  ReminderKind.wellness => l10n.notifWellnessBody,
  ReminderKind.custom => i.label ?? '',
  ReminderKind.warningFollowUp => l10n.notifWarningBody,
};

/// Keeps scheduled notifications in step with the plan (idempotent).
class ReminderSync {
  ReminderSync(this.ref);

  final Ref ref;

  Future<void> apply(List<PlannedNotification> plan) async {
    final service = ref.read(notificationServiceProvider);
    final l10n = lookupAppLocalizations(Locale(ref.read(languageProvider)));
    final content = ref.read(contentProvider);
    String label(String code) => switch (code) {
      'anc' => l10n.visitTypeAnc,
      'pnc' => l10n.visitTypePnc,
      'test' => l10n.visitTypeTest,
      'scan' => l10n.visitTypeScan,
      'other' => l10n.visitTypeOther,
      _ => content.vaccines.labels[code] ?? content.vaccines.label('anc_$code'),
    };
    if (plan.isEmpty) {
      await service.cancelAll();
    } else {
      await service.replaceAll(plan, (p) => notificationText(l10n, p, label));
    }
  }
}

/// Watches the plan and reschedules whenever it changes.
final reminderSyncProvider = Provider<ReminderSync>((ref) {
  final sync = ReminderSync(ref);
  ref.listen(
    notificationPlanProvider,
    (_, plan) => sync.apply(plan),
    fireImmediately: true,
  );
  return sync;
});

/// Asks for notification permission the first time it is needed, with an
/// explanation first. Returns whether notifications can be shown.
Future<bool> ensureNotificationPermission(
  BuildContext context,
  WidgetRef ref,
) async {
  final service = ref.read(notificationServiceProvider);
  if (await service.permissionGranted()) return true;
  final settings = ref.read(settingsRepositoryProvider);
  if (await settings.get(SettingKeys.notificationsAsked) == 'true') {
    return false;
  }
  if (!context.mounted) return false;
  final l10n = AppLocalizations.of(context);
  final allow = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      icon: const Icon(Icons.notifications_active_outlined),
      title: Text(l10n.permissionTitle),
      content: Text(l10n.permissionBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(c).pop(false),
          child: Text(l10n.permissionNotNow),
        ),
        FilledButton(
          onPressed: () => Navigator.of(c).pop(true),
          child: Text(l10n.permissionAllow),
        ),
      ],
    ),
  );
  await settings.set(SettingKeys.notificationsAsked, 'true');
  if (allow != true) return false;
  return service.requestPermission();
}

/// Date-only helper for reminder lists.
LocalDate dayOf(DateTime t) => LocalDate.fromDateTime(t);
