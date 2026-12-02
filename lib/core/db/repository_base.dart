import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../clock/clock.dart';
import 'app_database.dart';

/// Shared plumbing for repositories: ids, timestamps and the local audit log.
abstract class RepositoryBase {
  RepositoryBase(this.db, this.clock);

  final AppDatabase db;
  final Clock clock;

  static const _uuid = Uuid();

  String newId() => _uuid.v4();

  DateTime get now => clock.now();

  /// Records what changed (never the values) for privacy transparency.
  Future<void> audit(String action, String entity, [String? entityId]) {
    final t = now;
    return db
        .into(db.auditLogs)
        .insert(
          AuditLogsCompanion.insert(
            id: newId(),
            createdAt: t,
            updatedAt: t,
            action: action,
            entity: entity,
            entityId: Value(entityId),
            at: t,
          ),
        );
  }
}
