import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';

/// Data-subject rights: view, export and delete everything.
class PrivacyRepository extends RepositoryBase {
  PrivacyRepository(super.db, super.clock);

  /// Every row of every table, as JSON-ready maps keyed by table name.
  Future<Map<String, List<Map<String, Object?>>>> exportAll() async {
    final out = <String, List<Map<String, Object?>>>{};
    for (final table in db.allTables) {
      final rows = await db.select(table).get();
      out[table.actualTableName] = [
        for (final r in rows)
          if (r is DataClass) r.toJson() else <String, Object?>{},
      ];
    }
    await audit('export', 'all');
    return out;
  }

  Stream<List<AuditLogRow>> watchAudit() =>
      (db.select(db.auditLogs)
            ..orderBy([(t) => OrderingTerm.desc(t.at)])
            ..limit(200))
          .watch();

  /// Wipes all rows. Keys and notifications are cleared by the caller.
  Future<void> wipeAll() => db.wipe();
}
