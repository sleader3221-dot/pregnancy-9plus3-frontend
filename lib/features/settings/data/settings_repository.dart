import '../../../core/db/app_database.dart';

/// Key/value settings stored in the encrypted database.
class SettingsRepository {
  SettingsRepository(this.db);

  final AppDatabase db;

  Stream<Map<String, String>> watchAll() => db
      .select(db.appSettings)
      .watch()
      .map((rows) => {for (final r in rows) r.key: r.value});

  Future<Map<String, String>> all() async => {
    for (final r in await db.select(db.appSettings).get()) r.key: r.value,
  };

  Future<String?> get(String key) async => (await (db.select(
    db.appSettings,
  )..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> set(String key, String value) => db
      .into(db.appSettings)
      .insertOnConflictUpdate(
        AppSettingsCompanion.insert(key: key, value: value),
      );

  Future<void> remove(String key) =>
      (db.delete(db.appSettings)..where((t) => t.key.equals(key))).go();
}
