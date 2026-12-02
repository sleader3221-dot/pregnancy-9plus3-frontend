import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/db/providers.dart';
import '../../../core/l10n/gen/app_localizations.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/notifications/reminder_sync.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../domain/reminder_planner.dart';

/// Whether the OS currently allows notifications (refreshed on rebuild).
final notificationsAllowedProvider = FutureProvider.autoDispose<bool>(
  (ref) => ref.watch(notificationServiceProvider).permissionGranted(),
);

/// Upcoming reminders plus alert-fatigue controls (deck slides 4 and 18).
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key});

  static const addKey = Key('reminder-add');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final consent = ref.watch(remindersConsentProvider);
    final allowed = ref.watch(notificationsAllowedProvider).value ?? true;
    final plan = ref.watch(notificationPlanProvider);
    final prefs = ref.watch(reminderPreferencesProvider);
    final custom = (ref.watch(customRemindersProvider).value ?? const []).where(
      (r) => r.status == 'pending' && r.kind == 'custom',
    );
    final locale = Localizations.localeOf(context).toLanguageTag();
    final when = DateFormat.MMMEd(locale).add_jm();
    final settings = ref.read(settingsRepositoryProvider);

    String text(PlannedNotification p) {
      final t = notificationText(
        l10n,
        p,
        (code) => switch (code) {
          'anc' => l10n.visitTypeAnc,
          'pnc' => l10n.visitTypePnc,
          'test' => l10n.visitTypeTest,
          'scan' => l10n.visitTypeScan,
          'other' => l10n.visitTypeOther,
          _ =>
            ref.read(contentProvider).vaccines.labels[code] ??
                ref.read(contentProvider).vaccines.label('anc_$code'),
        },
      );
      return '${t.title}\n${t.body}';
    }

    String hm(int minutes) => MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60));

    Future<void> pickQuiet(bool start) async {
      final current = start ? prefs.quietStartMinutes : prefs.quietEndMinutes;
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
      );
      if (t != null) {
        await settings.set(
          start ? SettingKeys.quietStart : SettingKeys.quietEnd,
          '${t.hour * 60 + t.minute}',
        );
      }
    }

    return AppScaffold(
      title: l10n.remindersTitle,
      floatingActionButton: FloatingActionButton.extended(
        key: addKey,
        icon: const Icon(Icons.add_alert_outlined),
        label: Text(l10n.remindersAdd),
        onPressed: () => _addReminder(context, ref),
      ),
      children: [
        if (!consent)
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: Text(l10n.remindersConsentOff),
            ),
          )
        else if (!allowed)
          Card(
            child: ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: Text(l10n.notificationsOff),
              trailing: TextButton(
                onPressed: () async {
                  await ref
                      .read(notificationServiceProvider)
                      .requestPermission();
                  ref.invalidate(notificationsAllowedProvider);
                },
                child: Text(l10n.turnOn),
              ),
            ),
          ),
        Text(l10n.remindersUpcoming, style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.sm),
        if (plan.isEmpty) Text(l10n.remindersNone),
        for (final p in plan.take(12))
          Card(
            margin: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
            child: ListTile(
              leading: Icon(switch (p.channel) {
                ReminderChannel.critical => Icons.priority_high,
                ReminderChannel.care => Icons.event,
                ReminderChannel.wellness => Icons.self_improvement,
              }, color: theme.colorScheme.primary),
              title: Text(when.format(p.at)),
              subtitle: Text(text(p)),
            ),
          ),
        if (custom.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(l10n.remindersMine, style: theme.textTheme.titleLarge),
          for (final r in custom)
            ListTile(
              contentPadding: EdgeInsetsDirectional.zero,
              leading: const Icon(Icons.alarm),
              title: Text(r.note ?? ''),
              subtitle: Text(when.format(r.dueAt)),
              trailing: IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () =>
                    ref.read(reminderRepositoryProvider).delete(r.id),
              ),
            ),
        ],
        const SizedBox(height: AppSpacing.lg),
        Text(l10n.remindersSettings, style: theme.textTheme.titleLarge),
        SwitchListTile(
          contentPadding: EdgeInsetsDirectional.zero,
          title: Text(l10n.wellnessRemindersToggle),
          value: prefs.wellnessEnabled,
          onChanged: (v) =>
              settings.set(SettingKeys.wellnessReminders, v.toString()),
        ),
        Text(l10n.dailyCapLabel(prefs.dailyCap)),
        const SizedBox(height: AppSpacing.sm),
        SegmentedButton<int>(
          segments: [
            for (final n in [1, 2, 3])
              ButtonSegment(value: n, label: Text('$n')),
          ],
          selected: {prefs.dailyCap},
          onSelectionChanged: (s) =>
              settings.set(SettingKeys.dailyCap, '${s.first}'),
        ),
        const SizedBox(height: AppSpacing.md),
        ListTile(
          contentPadding: EdgeInsetsDirectional.zero,
          leading: const Icon(Icons.bedtime_outlined),
          title: Text(l10n.quietHours),
          subtitle: Text(
            '${l10n.quietHoursValue(hm(prefs.quietStartMinutes), hm(prefs.quietEndMinutes))}\n'
            '${l10n.quietHoursHelp}',
          ),
          isThreeLine: true,
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => pickQuiet(true),
                child: Text(hm(prefs.quietStartMinutes)),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton(
                onPressed: () => pickQuiet(false),
                child: Text(hm(prefs.quietEndMinutes)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

Future<void> _addReminder(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final note = TextEditingController();
  var priority = 'normal';
  final now = ref.read(clockProvider).now();
  var at = DateTime(now.year, now.month, now.day + 1, 9);
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => StatefulBuilder(
      builder: (c, setState) => AlertDialog(
        title: Text(l10n.remindersAdd),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const Key('reminder-note'),
                controller: note,
                decoration: InputDecoration(labelText: l10n.reminderNote),
              ),
              ListTile(
                contentPadding: EdgeInsetsDirectional.zero,
                leading: const Icon(Icons.schedule),
                title: Text(l10n.reminderDateTime),
                subtitle: Text(
                  DateFormat.yMMMd(Localizations.localeOf(c).toLanguageTag())
                      .add_jm()
                      .format(at),
                ),
                onTap: () async {
                  final d = await showDatePicker(
                    context: c,
                    firstDate: now,
                    lastDate: now.add(const Duration(days: 365)),
                    initialDate: at,
                  );
                  if (d == null || !c.mounted) return;
                  final t = await showTimePicker(
                    context: c,
                    initialTime: TimeOfDay.fromDateTime(at),
                  );
                  if (t == null) return;
                  setState(
                    () =>
                        at = DateTime(d.year, d.month, d.day, t.hour, t.minute),
                  );
                },
              ),
              Text(l10n.reminderPriority),
              const SizedBox(height: AppSpacing.xs),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'critical',
                    label: Text(l10n.priorityCritical),
                  ),
                  ButtonSegment(
                    value: 'normal',
                    label: Text(l10n.priorityNormal),
                  ),
                  ButtonSegment(value: 'low', label: Text(l10n.priorityLow)),
                ],
                selected: {priority},
                onSelectionChanged: (s) => setState(() => priority = s.first),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(c).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const Key('reminder-save'),
            onPressed: () => Navigator.of(c).pop(note.text.trim().isNotEmpty),
            child: Text(l10n.save),
          ),
        ],
      ),
    ),
  );
  if (ok == true) {
    await ref
        .read(reminderRepositoryProvider)
        .add(
          kind: 'custom',
          dueAt: at,
          priority: priority,
          note: note.text.trim(),
        );
    if (context.mounted) await ensureNotificationPermission(context, ref);
  }
  note.dispose();
}
