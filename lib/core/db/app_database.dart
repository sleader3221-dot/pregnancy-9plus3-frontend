import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../domain/local_date.dart';
import 'tables.dart';

part 'app_database.g.dart';

const _tables = [
  UserProfiles,
  ConsentRecords,
  Pregnancies,
  MedicalHistories,
  AncVisits,
  HealthEntries,
  Reminders,
  BirthRecords,
  Children,
  ImmunisationDoses,
  GrowthMeasurements,
  MilestoneObservations,
  EmergencyContacts,
  AuditLogs,
  AppSettings,
];

@DriftDatabase(tables: _tables)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// In-memory database for tests.
  factory AppDatabase.memory() => AppDatabase(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// Deletes every row in every table (privacy "delete everything").
  Future<void> wipe() => transaction(() async {
    for (final table in allTables) {
      await delete(table).go();
    }
  });
}

const databaseFileName = 'care93.db';

Future<File> databaseFile() async {
  final dir = await getApplicationSupportDirectory();
  return File(p.join(dir.path, databaseFileName));
}

/// Opens the SQLCipher database with [hexKey] (64 hex chars).
///
/// Fails closed: if the native library is not SQLCipher, the key would be
/// silently ignored, so opening throws instead of writing plain text.
AppDatabase openEncryptedDatabase(File file, String hexKey) {
  assert(RegExp(r'^[0-9a-f]{64}$').hasMatch(hexKey));
  return AppDatabase(
    NativeDatabase.createInBackground(
      file,
      setup: (db) {
        final version = db.select('PRAGMA cipher_version');
        if (version.isEmpty) {
          throw StateError('SQLCipher is not available; refusing to open.');
        }
        db.execute("PRAGMA key = \"x'$hexKey'\"");
        // Fails here if the key is wrong.
        db.select('SELECT count(*) FROM sqlite_master');
      },
    ),
  );
}

/// Deletes the database file and its journal files.
Future<void> deleteDatabaseFiles(File file) async {
  for (final suffix in ['', '-wal', '-shm', '-journal']) {
    final f = File('${file.path}$suffix');
    if (f.existsSync()) await f.delete();
  }
}
