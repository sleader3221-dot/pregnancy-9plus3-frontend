import 'package:drift/drift.dart';

import '../../domain/local_date.dart';

/// Stores [LocalDate] as `yyyy-MM-dd` text so day counts never drift.
class LocalDateConverter extends TypeConverter<LocalDate, String>
    with JsonTypeConverter<LocalDate, String> {
  const LocalDateConverter();

  @override
  LocalDate fromSql(String fromDb) => LocalDate.parse(fromDb);

  @override
  String toSql(LocalDate value) => value.toIso();
}

/// Columns every table has, so optional sync can work later.
mixin RecordColumns on Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// self | clinician | asha
  TextColumn get source => text().withDefault(const Constant('self'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('UserProfileRow')
class UserProfiles extends Table with RecordColumns {
  TextColumn get displayName => text()();
  IntColumn get ageYears => integer().nullable()();
  TextColumn get district => text().nullable()();
  TextColumn get state => text().nullable()();
  TextColumn get language => text()();
  TextColumn get phone => text().nullable()();
}

@DataClassName('ConsentRow')
class ConsentRecords extends Table with RecordColumns {
  TextColumn get consentVersion => text()();

  /// JSON list of purpose codes: core, reminders, sync, analytics.
  TextColumn get purposes => text()();
  DateTimeColumn get grantedAt => dateTime()();
  DateTimeColumn get withdrawnAt => dateTime().nullable()();
}

@DataClassName('PregnancyRow')
class Pregnancies extends Table with RecordColumns {
  TextColumn get lmpDate => text().map(const LocalDateConverter()).nullable()();
  TextColumn get eddLmp => text().map(const LocalDateConverter()).nullable()();
  TextColumn get eddClinician =>
      text().map(const LocalDateConverter()).nullable()();

  /// lmp | clinician
  TextColumn get eddSource => text()();
  IntColumn get gravida => integer().nullable()();
  IntColumn get para => integer().nullable()();

  /// ongoing | delivered | ended
  TextColumn get status => text().withDefault(const Constant('ongoing'))();
  TextColumn get outcomeDate =>
      text().map(const LocalDateConverter()).nullable()();

  /// Td vaccine received in a pregnancy within the last 3 years (null = unknown).
  BoolColumn get tdWithinThreeYears => boolean().nullable()();
}

@DataClassName('MedicalHistoryRow')
class MedicalHistories extends Table with RecordColumns {
  TextColumn get conditions => text().nullable()();
  TextColumn get allergies => text().nullable()();
  TextColumn get reportedMedicines => text().nullable()();
  TextColumn get previousComplications => text().nullable()();
}

@DataClassName('AncVisitRow')
class AncVisits extends Table with RecordColumns {
  TextColumn get scheduledDate => text().map(const LocalDateConverter())();
  TextColumn get completedDate =>
      text().map(const LocalDateConverter()).nullable()();

  /// anc | pnc | test | scan | other — or an anc_schedule code.
  TextColumn get type => text()();
  TextColumn get notes => text().nullable()();
  TextColumn get clinicianAdvice => text().nullable()();
}

@DataClassName('HealthEntryRow')
class HealthEntries extends Table with RecordColumns {
  /// bp | weight | symptom | test_result | sleep | mood | hydration | meal
  TextColumn get type => text()();
  TextColumn get valueJson => text()();
  DateTimeColumn get recordedAt => dateTime()();
}

@DataClassName('ReminderRow')
class Reminders extends Table with RecordColumns {
  TextColumn get kind => text()();
  TextColumn get refId => text().nullable()();
  DateTimeColumn get dueAt => dateTime()();

  /// critical | normal | low
  TextColumn get priority => text()();

  /// pending | done | dismissed
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get snoozedUntil => dateTime().nullable()();

  /// Free text for user-created reminders (e.g. a medicine the clinician advised).
  TextColumn get note => text().nullable()();
}

@DataClassName('BirthRecordRow')
class BirthRecords extends Table with RecordColumns {
  TextColumn get dateOfBirth => text().map(const LocalDateConverter())();
  IntColumn get gestationalAgeWeeksAtBirth => integer()();
  IntColumn get gestationalAgeDaysAtBirth => integer()();
  IntColumn get birthWeightGrams => integer().nullable()();

  /// female | male | other
  TextColumn get sex => text()();
  TextColumn get deliveryPlace => text().nullable()();
  TextColumn get deliveryType => text().nullable()();
}

@DataClassName('ChildRow')
class Children extends Table with RecordColumns {
  TextColumn get name => text()();
  TextColumn get dateOfBirth => text().map(const LocalDateConverter())();
  TextColumn get sex => text()();
  TextColumn get birthRecordId => text().nullable()();

  /// Gestational age at birth in days (for corrected age); null = term/unknown.
  IntColumn get gestationalAgeDaysAtBirth => integer().nullable()();

  /// JE vaccine offered in the family's district (TODO(clinical): endemic list).
  BoolColumn get jeOffered => boolean().withDefault(const Constant(false))();
}

@DataClassName('ImmunisationDoseRow')
class ImmunisationDoses extends Table with RecordColumns {
  TextColumn get childId => text().nullable()();
  TextColumn get pregnancyId => text().nullable()();
  TextColumn get vaccineCode => text()();
  IntColumn get doseNumber => integer().withDefault(const Constant(1))();
  TextColumn get givenDate =>
      text().map(const LocalDateConverter()).nullable()();
  TextColumn get batchNo => text().nullable()();
  TextColumn get place => text().nullable()();
  BoolColumn get recordedFromCard =>
      boolean().withDefault(const Constant(false))();
}

@DataClassName('GrowthMeasurementRow')
class GrowthMeasurements extends Table with RecordColumns {
  TextColumn get childId => text()();
  TextColumn get measuredOn => text().map(const LocalDateConverter())();
  RealColumn get weightKg => real().nullable()();
  RealColumn get lengthHeightCm => real().nullable()();
  RealColumn get headCircumferenceCm => real().nullable()();
}

@DataClassName('MilestoneObservationRow')
class MilestoneObservations extends Table with RecordColumns {
  TextColumn get childId => text()();
  TextColumn get milestoneCode => text()();
  TextColumn get observedOn => text().map(const LocalDateConverter())();

  /// yes | not_yet | unsure
  TextColumn get status => text()();
}

@DataClassName('EmergencyContactRow')
class EmergencyContacts extends Table with RecordColumns {
  TextColumn get label => text()();
  TextColumn get phone => text()();
  BoolColumn get isPrimary => boolean().withDefault(const Constant(false))();
}

@DataClassName('AuditLogRow')
class AuditLogs extends Table with RecordColumns {
  TextColumn get action => text()();
  TextColumn get entity => text()();
  TextColumn get entityId => text().nullable()();
  DateTimeColumn get at => dateTime()();
}

/// Local key/value settings (language, quiet hours, reminder preferences).
@DataClassName('SettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
