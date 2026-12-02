import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';
import '../../../domain/local_date.dart';
import '../../../domain/pregnancy_dates.dart';

class PregnancyRepository extends RepositoryBase {
  PregnancyRepository(super.db, super.clock);

  SimpleSelectStatement<$PregnanciesTable, PregnancyRow> _latest() =>
      db.select(db.pregnancies)
        ..where((t) => t.deletedAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(1);

  /// The most recent pregnancy (ongoing or delivered).
  Stream<PregnancyRow?> watchLatest() => _latest().watchSingleOrNull();

  Future<PregnancyRow?> latest() => _latest().getSingleOrNull();

  /// Registers a pregnancy from the LMP and/or a clinician-confirmed EDD.
  Future<String> register({
    LocalDate? lmp,
    LocalDate? eddClinician,
    int? gravida,
    int? para,
    bool? tdWithinThreeYears,
  }) async {
    if (lmp == null && eddClinician == null) {
      throw ArgumentError('LMP or clinician EDD is required');
    }
    final t = now;
    final id = newId();
    final eddLmp = lmp == null ? null : eddFromLmp(lmp);
    await db
        .into(db.pregnancies)
        .insert(
          PregnanciesCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            lmpDate: Value(lmp),
            eddLmp: Value(eddLmp),
            eddClinician: Value(eddClinician),
            eddSource: eddClinician != null
                ? EddSource.clinician.name
                : EddSource.lmp.name,
            gravida: Value(gravida),
            para: Value(para),
            tdWithinThreeYears: Value(tdWithinThreeYears),
            source: Value(eddClinician != null ? 'clinician' : 'self'),
          ),
        );
    await audit('create', 'pregnancy', id);
    return id;
  }

  /// Rule S5: a clinician-confirmed EDD overrides the LMP calculation.
  Future<void> setClinicianEdd(String id, LocalDate? edd) async {
    await (db.update(db.pregnancies)..where((t) => t.id.equals(id))).write(
      PregnanciesCompanion(
        updatedAt: Value(now),
        eddClinician: Value(edd),
        eddSource: Value(
          edd != null ? EddSource.clinician.name : EddSource.lmp.name,
        ),
      ),
    );
    await audit('update', 'pregnancy', id);
  }

  Future<void> setTdHistory(String id, bool? withinThreeYears) async {
    await (db.update(db.pregnancies)..where((t) => t.id.equals(id))).write(
      PregnanciesCompanion(
        updatedAt: Value(now),
        tdWithinThreeYears: Value(withinThreeYears),
      ),
    );
    await audit('update', 'pregnancy', id);
  }

  Future<void> markDelivered(String id, LocalDate date) async {
    await (db.update(db.pregnancies)..where((t) => t.id.equals(id))).write(
      PregnanciesCompanion(
        updatedAt: Value(now),
        status: const Value('delivered'),
        outcomeDate: Value(date),
      ),
    );
    await audit('update', 'pregnancy', id);
  }
}
