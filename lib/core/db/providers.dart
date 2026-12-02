import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/anc/data/anc_repository.dart';
import '../../features/child_immunisation/data/child_repository.dart';
import '../../features/onboarding/data/profile_repository.dart';
import '../../features/pregnancy/data/pregnancy_repository.dart';
import '../../features/privacy/data/privacy_repository.dart';
import '../../features/reminders/data/reminder_repository.dart';
import '../../features/settings/data/settings_repository.dart';
import '../../features/wellness/data/health_repository.dart';
import '../clock/clock.dart';
import 'app_database.dart';

/// Overridden in tests with a [FixedClock].
final clockProvider = Provider<Clock>((ref) => const SystemClock());

/// Overridden in main() with the opened, encrypted database.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw StateError('Database not opened'),
);

final profileRepositoryProvider = Provider(
  (ref) =>
      ProfileRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final pregnancyRepositoryProvider = Provider(
  (ref) => PregnancyRepository(
    ref.watch(databaseProvider),
    ref.watch(clockProvider),
  ),
);
final ancRepositoryProvider = Provider(
  (ref) => AncRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final healthRepositoryProvider = Provider(
  (ref) =>
      HealthRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final childRepositoryProvider = Provider(
  (ref) =>
      ChildRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final reminderRepositoryProvider = Provider(
  (ref) =>
      ReminderRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
final settingsRepositoryProvider = Provider(
  (ref) => SettingsRepository(ref.watch(databaseProvider)),
);
final privacyRepositoryProvider = Provider(
  (ref) =>
      PrivacyRepository(ref.watch(databaseProvider), ref.watch(clockProvider)),
);
