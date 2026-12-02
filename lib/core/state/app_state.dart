import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/local_date.dart';
import '../../domain/pregnancy_dates.dart';
import '../content/content_models.dart';
import '../content/content_repository.dart';
import '../db/app_database.dart';
import '../db/providers.dart';

/// Setting keys stored in the app_settings table.
abstract final class SettingKeys {
  static const language = 'language';
  static const themeMode = 'theme_mode';
  static const quietStart = 'quiet_start_minutes';
  static const quietEnd = 'quiet_end_minutes';
  static const wellnessReminders = 'wellness_reminders';
  static const dailyCap = 'daily_cap';
  static const exactTime = 'exact_time';
  static const appLock = 'app_lock';
  static const activeMode = 'active_mode';
  static const notificationsAsked = 'notifications_asked';
}

/// Settings read before runApp, so the first frame uses the right language.
final initialSettingsProvider = Provider<Map<String, String>>((ref) => {});

final settingsProvider = StreamProvider<Map<String, String>>(
  (ref) => ref.watch(settingsRepositoryProvider).watchAll(),
);

/// Current settings, falling back to the values loaded at start-up.
final currentSettingsProvider = Provider<Map<String, String>>(
  (ref) =>
      ref.watch(settingsProvider).value ?? ref.watch(initialSettingsProvider),
);

final languageProvider = Provider<String>(
  (ref) => ref.watch(currentSettingsProvider)[SettingKeys.language] ?? 'en',
);

/// Today's date; refreshed when the app resumes.
class TodayNotifier extends Notifier<LocalDate> {
  @override
  LocalDate build() => ref.watch(clockProvider).today();

  void refresh() {
    final now = ref.read(clockProvider).today();
    if (now != state) state = now;
  }
}

final todayProvider = NotifierProvider<TodayNotifier, LocalDate>(
  TodayNotifier.new,
);

final contentProvider = Provider<ContentBundle>(
  (ref) => ref
      .watch(contentCatalogProvider)
      .forLanguage(ref.watch(languageProvider)),
);

final profileProvider = StreamProvider<UserProfileRow?>(
  (ref) => ref.watch(profileRepositoryProvider).watchProfile(),
);

final consentProvider = StreamProvider<ConsentRow?>(
  (ref) => ref.watch(profileRepositoryProvider).watchActiveConsent(),
);

final pregnancyProvider = StreamProvider<PregnancyRow?>(
  (ref) => ref.watch(pregnancyRepositoryProvider).watchLatest(),
);

/// The current pregnancy stage, or null when there is no ongoing pregnancy.
final pregnancyStageProvider = Provider<PregnancyStage?>((ref) {
  final p = ref.watch(pregnancyProvider).value;
  if (p == null || p.status != 'ongoing') return null;
  if (p.eddLmp == null && p.eddClinician == null) return null;
  return PregnancyStage.from(
    today: ref.watch(todayProvider),
    eddLmp: p.eddLmp,
    eddClinician: p.eddClinician,
  );
});

final emergencyContactsProvider = StreamProvider<List<EmergencyContactRow>>(
  (ref) => ref.watch(profileRepositoryProvider).watchContacts(),
);

final ancVisitsProvider = StreamProvider<List<AncVisitRow>>(
  (ref) => ref.watch(ancRepositoryProvider).watchVisits(),
);

/// The next visit that is not completed and not in the past.
final nextVisitProvider = Provider<AncVisitRow?>((ref) {
  final today = ref.watch(todayProvider);
  final visits = ref.watch(ancVisitsProvider).value ?? const [];
  for (final v in visits) {
    if (v.completedDate == null && !v.scheduledDate.isBefore(today)) return v;
  }
  return null;
});

final childrenProvider = StreamProvider<List<ChildRow>>(
  (ref) => ref.watch(childRepositoryProvider).watchChildren(),
);

/// Whether onboarding was completed when the app started.
final onboardingCompleteProvider = Provider<bool>((ref) => false);
