import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';
import '../../../domain/local_date.dart';

class AncRepository extends RepositoryBase {
  AncRepository(super.db, super.clock);

  Stream<List<AncVisitRow>> watchVisits() =>
      (db.select(db.ancVisits)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.scheduledDate)]))
          .watch();

  Future<List<AncVisitRow>> visits() =>
      (db.select(db.ancVisits)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.scheduledDate)]))
          .get();

  Future<String> addVisit({
    required LocalDate date,
    required String type,
    String? notes,
    String? source,
  }) async {
    final t = now;
    final id = newId();
    await db
        .into(db.ancVisits)
        .insert(
          AncVisitsCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            scheduledDate: date,
            type: type,
            notes: Value(notes),
            source: Value(source ?? 'self'),
          ),
        );
    await audit('create', 'anc_visit', id);
    return id;
  }

  Future<void> updateVisit(
    String id, {
    required LocalDate date,
    required String type,
    String? notes,
  }) async {
    await (db.update(db.ancVisits)..where((t) => t.id.equals(id))).write(
      AncVisitsCompanion(
        updatedAt: Value(now),
        scheduledDate: Value(date),
        type: Value(type),
        notes: Value(notes),
      ),
    );
    await audit('update', 'anc_visit', id);
  }

  Future<void> completeVisit(
    String id, {
    required LocalDate completedOn,
    String? clinicianAdvice,
  }) async {
    await (db.update(db.ancVisits)..where((t) => t.id.equals(id))).write(
      AncVisitsCompanion(
        updatedAt: Value(now),
        completedDate: Value(completedOn),
        clinicianAdvice: Value(clinicianAdvice),
      ),
    );
    await audit('complete', 'anc_visit', id);
  }

  Future<void> deleteVisit(String id) async {
    await (db.delete(db.ancVisits)..where((t) => t.id.equals(id))).go();
    await audit('delete', 'anc_visit', id);
  }
}
