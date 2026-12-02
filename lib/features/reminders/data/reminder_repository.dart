import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';

/// User-created reminders (e.g. a clinician-advised medicine time).
/// Visit and vaccine reminders are derived from records by the planner.
class ReminderRepository extends RepositoryBase {
  ReminderRepository(super.db, super.clock);

  Stream<List<ReminderRow>> watchReminders() =>
      (db.select(db.reminders)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.dueAt)]))
          .watch();

  Future<List<ReminderRow>> reminders() =>
      (db.select(db.reminders)..where((t) => t.deletedAt.isNull())).get();

  Future<String> add({
    required String kind,
    required DateTime dueAt,
    required String priority,
    String? note,
    String? refId,
  }) async {
    final t = now;
    final id = newId();
    await db
        .into(db.reminders)
        .insert(
          RemindersCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            kind: kind,
            dueAt: dueAt,
            priority: priority,
            note: Value(note),
            refId: Value(refId),
          ),
        );
    await audit('create', 'reminder', id);
    return id;
  }

  Future<void> setStatus(String id, String status) async {
    await (db.update(db.reminders)..where((t) => t.id.equals(id))).write(
      RemindersCompanion(updatedAt: Value(now), status: Value(status)),
    );
    await audit('update', 'reminder', id);
  }

  Future<void> snooze(String id, DateTime until) async {
    await (db.update(db.reminders)..where((t) => t.id.equals(id))).write(
      RemindersCompanion(updatedAt: Value(now), snoozedUntil: Value(until)),
    );
    await audit('snooze', 'reminder', id);
  }

  Future<void> delete(String id) async {
    await (db.delete(db.reminders)..where((t) => t.id.equals(id))).go();
    await audit('delete', 'reminder', id);
  }
}
