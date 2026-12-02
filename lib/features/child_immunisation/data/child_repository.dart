import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';
import '../../../domain/local_date.dart';

/// Birth, child profile, vaccine doses, growth and milestones.
class ChildRepository extends RepositoryBase {
  ChildRepository(super.db, super.clock);

  // Birth + child ---------------------------------------------------------------

  /// Records the birth and creates the child profile in one transaction.
  Future<String> recordBirth({
    required LocalDate dateOfBirth,
    required int gaWeeks,
    required int gaDays,
    required String sex,
    required String childName,
    int? birthWeightGrams,
    String? deliveryPlace,
    String? deliveryType,
  }) async {
    final t = now;
    final birthId = newId();
    final childId = newId();
    await db.transaction(() async {
      await db
          .into(db.birthRecords)
          .insert(
            BirthRecordsCompanion.insert(
              id: birthId,
              createdAt: t,
              updatedAt: t,
              dateOfBirth: dateOfBirth,
              gestationalAgeWeeksAtBirth: gaWeeks,
              gestationalAgeDaysAtBirth: gaDays,
              birthWeightGrams: Value(birthWeightGrams),
              sex: sex,
              deliveryPlace: Value(deliveryPlace),
              deliveryType: Value(deliveryType),
            ),
          );
      await db
          .into(db.children)
          .insert(
            ChildrenCompanion.insert(
              id: childId,
              createdAt: t,
              updatedAt: t,
              name: childName,
              dateOfBirth: dateOfBirth,
              sex: sex,
              birthRecordId: Value(birthId),
              gestationalAgeDaysAtBirth: Value(gaWeeks * 7 + gaDays),
            ),
          );
    });
    await audit('create', 'birth_record', birthId);
    await audit('create', 'child', childId);
    return childId;
  }

  Stream<List<ChildRow>> watchChildren() =>
      (db.select(db.children)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.dateOfBirth)]))
          .watch();

  Future<List<ChildRow>> children() =>
      (db.select(db.children)..where((t) => t.deletedAt.isNull())).get();

  Future<BirthRecordRow?> birthRecord(String id) => (db.select(
    db.birthRecords,
  )..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<void> setJeOffered(String childId, bool offered) async {
    await (db.update(db.children)..where((t) => t.id.equals(childId))).write(
      ChildrenCompanion(updatedAt: Value(now), jeOffered: Value(offered)),
    );
    await audit('update', 'child', childId);
  }

  // Doses -----------------------------------------------------------------------

  Stream<List<ImmunisationDoseRow>> watchDoses({
    String? childId,
    String? pregnancyId,
  }) =>
      (db.select(db.immunisationDoses)..where(
            (t) =>
                t.deletedAt.isNull() &
                (childId != null
                    ? t.childId.equals(childId)
                    : t.pregnancyId.equals(pregnancyId ?? '')),
          ))
          .watch();

  Future<void> recordDose({
    String? childId,
    String? pregnancyId,
    required String vaccineCode,
    required LocalDate givenDate,
    String? batchNo,
    String? place,
    bool recordedFromCard = false,
  }) async {
    final t = now;
    final id = newId();
    await db
        .into(db.immunisationDoses)
        .insert(
          ImmunisationDosesCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            childId: Value(childId),
            pregnancyId: Value(pregnancyId),
            vaccineCode: vaccineCode,
            givenDate: Value(givenDate),
            batchNo: Value(batchNo),
            place: Value(place),
            recordedFromCard: Value(recordedFromCard),
          ),
        );
    await audit('create', 'immunisation_dose', id);
  }

  Future<void> deleteDose(String id) async {
    await (db.delete(db.immunisationDoses)..where((t) => t.id.equals(id))).go();
    await audit('delete', 'immunisation_dose', id);
  }

  // Growth ----------------------------------------------------------------------

  Stream<List<GrowthMeasurementRow>> watchGrowth(String childId) =>
      (db.select(db.growthMeasurements)
            ..where((t) => t.deletedAt.isNull() & t.childId.equals(childId))
            ..orderBy([(t) => OrderingTerm.asc(t.measuredOn)]))
          .watch();

  Future<void> addGrowth({
    required String childId,
    required LocalDate measuredOn,
    double? weightKg,
    double? lengthHeightCm,
    double? headCircumferenceCm,
  }) async {
    final t = now;
    final id = newId();
    await db
        .into(db.growthMeasurements)
        .insert(
          GrowthMeasurementsCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            childId: childId,
            measuredOn: measuredOn,
            weightKg: Value(weightKg),
            lengthHeightCm: Value(lengthHeightCm),
            headCircumferenceCm: Value(headCircumferenceCm),
          ),
        );
    await audit('create', 'growth_measurement', id);
  }

  Future<void> deleteGrowth(String id) async {
    await (db.delete(
      db.growthMeasurements,
    )..where((t) => t.id.equals(id))).go();
    await audit('delete', 'growth_measurement', id);
  }

  // Milestones ------------------------------------------------------------------

  Stream<List<MilestoneObservationRow>> watchMilestones(String childId) =>
      (db.select(db.milestoneObservations)
            ..where((t) => t.deletedAt.isNull() & t.childId.equals(childId)))
          .watch();

  /// Stores the latest answer for a milestone (replaces any earlier one).
  Future<void> setMilestone({
    required String childId,
    required String code,
    required String status,
    required LocalDate observedOn,
  }) async {
    final t = now;
    final id = newId();
    await db.transaction(() async {
      await (db.delete(db.milestoneObservations)..where(
            (r) => r.childId.equals(childId) & r.milestoneCode.equals(code),
          ))
          .go();
      await db
          .into(db.milestoneObservations)
          .insert(
            MilestoneObservationsCompanion.insert(
              id: id,
              createdAt: t,
              updatedAt: t,
              childId: childId,
              milestoneCode: code,
              observedOn: observedOn,
              status: status,
            ),
          );
    });
    await audit('update', 'milestone_observation', id);
  }
}
