import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';

/// Current consent text version. Bump when the privacy notice changes.
const currentConsentVersion = '2026-12-01';

/// Consent purposes (DPDP: purpose-specific).
abstract final class ConsentPurpose {
  static const core = 'core';
  static const reminders = 'reminders';
  static const sync = 'sync';
  static const analytics = 'analytics';
}

class ProfileRepository extends RepositoryBase {
  ProfileRepository(super.db, super.clock);

  Stream<UserProfileRow?> watchProfile() =>
      (db.select(db.userProfiles)
            ..where((t) => t.deletedAt.isNull())
            ..limit(1))
          .watchSingleOrNull();

  Future<UserProfileRow?> profile() =>
      (db.select(db.userProfiles)
            ..where((t) => t.deletedAt.isNull())
            ..limit(1))
          .getSingleOrNull();

  Future<String> saveProfile({
    required String displayName,
    required String language,
    int? ageYears,
    String? district,
    String? state,
    String? phone,
  }) async {
    final existing = await profile();
    final t = now;
    if (existing == null) {
      final id = newId();
      await db
          .into(db.userProfiles)
          .insert(
            UserProfilesCompanion.insert(
              id: id,
              createdAt: t,
              updatedAt: t,
              displayName: displayName,
              language: language,
              ageYears: Value(ageYears),
              district: Value(district),
              state: Value(state),
              phone: Value(phone),
            ),
          );
      await audit('create', 'user_profile', id);
      return id;
    }
    await (db.update(
      db.userProfiles,
    )..where((r) => r.id.equals(existing.id))).write(
      UserProfilesCompanion(
        updatedAt: Value(t),
        displayName: Value(displayName),
        language: Value(language),
        ageYears: Value(ageYears),
        district: Value(district),
        state: Value(state),
        phone: Value(phone),
      ),
    );
    await audit('update', 'user_profile', existing.id);
    return existing.id;
  }

  // Consent ------------------------------------------------------------------

  Stream<ConsentRow?> watchActiveConsent() =>
      (db.select(db.consentRecords)
            ..where((t) => t.withdrawnAt.isNull() & t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.grantedAt)])
            ..limit(1))
          .watchSingleOrNull();

  Future<ConsentRow?> activeConsent() =>
      (db.select(db.consentRecords)
            ..where((t) => t.withdrawnAt.isNull() & t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.grantedAt)])
            ..limit(1))
          .getSingleOrNull();

  /// Grants consent for [purposes], replacing any earlier active record.
  Future<void> grantConsent(Set<String> purposes) async {
    final t = now;
    await db.transaction(() async {
      await (db.update(db.consentRecords)..where((r) => r.withdrawnAt.isNull()))
          .write(ConsentRecordsCompanion(withdrawnAt: Value(t)));
      final id = newId();
      await db
          .into(db.consentRecords)
          .insert(
            ConsentRecordsCompanion.insert(
              id: id,
              createdAt: t,
              updatedAt: t,
              consentVersion: currentConsentVersion,
              purposes: jsonEncode(purposes.toList()..sort()),
              grantedAt: t,
            ),
          );
      await audit('grant', 'consent_record', id);
    });
  }

  /// Withdrawing is as easy as granting (one call).
  Future<void> withdrawConsent() async {
    final t = now;
    await (db.update(
      db.consentRecords,
    )..where((r) => r.withdrawnAt.isNull())).write(
      ConsentRecordsCompanion(withdrawnAt: Value(t), updatedAt: Value(t)),
    );
    await audit('withdraw', 'consent_record');
  }

  static Set<String> purposesOf(ConsentRow row) =>
      (jsonDecode(row.purposes) as List<Object?>).cast<String>().toSet();

  // Medical history (all optional) -------------------------------------------

  Future<MedicalHistoryRow?> medicalHistory() =>
      (db.select(db.medicalHistories)
            ..where((t) => t.deletedAt.isNull())
            ..limit(1))
          .getSingleOrNull();

  Future<void> saveMedicalHistory({
    String? conditions,
    String? allergies,
    String? reportedMedicines,
    String? previousComplications,
  }) async {
    String? clean(String? v) => (v == null || v.trim().isEmpty) ? null : v;
    final existing = await medicalHistory();
    final t = now;
    final companion = MedicalHistoriesCompanion(
      updatedAt: Value(t),
      conditions: Value(clean(conditions)),
      allergies: Value(clean(allergies)),
      reportedMedicines: Value(clean(reportedMedicines)),
      previousComplications: Value(clean(previousComplications)),
    );
    if (existing == null) {
      final id = newId();
      await db
          .into(db.medicalHistories)
          .insert(companion.copyWith(id: Value(id), createdAt: Value(t)));
      await audit('create', 'medical_history', id);
    } else {
      await (db.update(
        db.medicalHistories,
      )..where((r) => r.id.equals(existing.id))).write(companion);
      await audit('update', 'medical_history', existing.id);
    }
  }

  // Emergency contacts ---------------------------------------------------------

  Stream<List<EmergencyContactRow>> watchContacts() =>
      (db.select(db.emergencyContacts)
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([
              (t) => OrderingTerm.desc(t.isPrimary),
              (t) => OrderingTerm.asc(t.createdAt),
            ]))
          .watch();

  Future<void> addContact({
    required String label,
    required String phone,
    bool isPrimary = false,
  }) async {
    final t = now;
    final id = newId();
    await db.transaction(() async {
      if (isPrimary) {
        await db
            .update(db.emergencyContacts)
            .write(const EmergencyContactsCompanion(isPrimary: Value(false)));
      }
      await db
          .into(db.emergencyContacts)
          .insert(
            EmergencyContactsCompanion.insert(
              id: id,
              createdAt: t,
              updatedAt: t,
              label: label,
              phone: phone,
              isPrimary: Value(isPrimary),
            ),
          );
    });
    await audit('create', 'emergency_contact', id);
  }

  Future<void> deleteContact(String id) async {
    await (db.delete(db.emergencyContacts)..where((t) => t.id.equals(id))).go();
    await audit('delete', 'emergency_contact', id);
  }
}
