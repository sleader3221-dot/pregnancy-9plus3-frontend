import '../../../core/clock/clock.dart';
import '../../../core/db/app_database.dart';
import '../../anc/data/anc_repository.dart';
import '../../onboarding/data/profile_repository.dart';
import '../../pregnancy/data/pregnancy_repository.dart';
import '../../wellness/data/health_repository.dart';
import 'settings_repository.dart';

/// Fictional demo data (rule S7), used only in DEMO_BUILD.
///
/// Mother "Meera", 26, Kalaburagi — today is week 24 — next ANC in 3 days,
/// and two weeks of BP, weight and mood logs.
class DemoSeeder {
  DemoSeeder(this.db, this.clock);

  final AppDatabase db;
  final Clock clock;

  /// Days of gestation on the seed day: 23w 3d → "Week 24".
  static const demoGestationDays = 23 * 7 + 3;

  Future<bool> seedIfEmpty() async {
    if (await ProfileRepository(db, clock).profile() != null) return false;
    await seedMother();
    return true;
  }

  Future<void> seedMother() async {
    final today = clock.today();
    final profiles = ProfileRepository(db, clock);
    await SettingsRepository(db).set('language', 'en');
    await profiles.grantConsent({
      ConsentPurpose.core,
      ConsentPurpose.reminders,
    });
    await profiles.saveProfile(
      displayName: 'Meera',
      language: 'en',
      ageYears: 26,
      district: 'Kalaburagi',
      state: 'Karnataka',
    );
    await PregnancyRepository(
      db,
      clock,
    ).register(lmp: today.addDays(-demoGestationDays), gravida: 1);
    final anc = AncRepository(db, clock);
    await anc.addVisit(date: today.addDays(3), type: 'anc');
    await anc.addVisit(
      date: today.addDays(-demoGestationDays + 24 * 7),
      type: 'gdm_screening',
    );
    final health = HealthRepository(db, clock);
    final now = clock.now();
    for (var d = 14; d >= 1; d--) {
      final at = DateTime(now.year, now.month, now.day - d, 9);
      if (d.isEven) {
        await health.addEntry(HealthEntryType.bp, {
          'systolic': 108 + (d % 5) * 2,
          'diastolic': 70 + (d % 4) * 2,
        }, recordedAt: at);
      }
      if (d % 7 == 0) {
        await health.addEntry(HealthEntryType.weight, {
          'kg': 58.0 + (14 - d) * 0.05,
        }, recordedAt: at);
      }
      await health.addEntry(HealthEntryType.mood, {
        'score': 3 + (d % 3),
      }, recordedAt: at.add(const Duration(hours: 11)));
    }
  }
}
