import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/core/clock/clock.dart';
import 'package:pregnancy93/core/db/app_database.dart';
import 'package:pregnancy93/domain/local_date.dart';
import 'package:pregnancy93/features/anc/data/anc_repository.dart';
import 'package:pregnancy93/features/child_immunisation/data/child_repository.dart';
import 'package:pregnancy93/features/onboarding/data/profile_repository.dart';
import 'package:pregnancy93/features/pregnancy/data/pregnancy_repository.dart';
import 'package:pregnancy93/features/privacy/data/privacy_repository.dart';
import 'package:pregnancy93/features/reminders/data/reminder_repository.dart';
import 'package:pregnancy93/features/settings/data/settings_repository.dart';
import 'package:pregnancy93/features/wellness/data/health_repository.dart';

void main() {
  late AppDatabase db;
  late FixedClock clock;

  setUp(() {
    db = AppDatabase.memory();
    clock = FixedClock(DateTime(2026, 12, 2, 10));
  });
  tearDown(() => db.close());

  test('profile, consent, history and contacts', () async {
    final repo = ProfileRepository(db, clock);
    expect(await repo.profile(), isNull);
    final id = await repo.saveProfile(displayName: 'Meera', language: 'kn');
    expect(
      await repo.saveProfile(
        displayName: 'Meera R',
        language: 'en',
        ageYears: 26,
      ),
      id,
    );
    final p = (await repo.profile())!;
    expect((p.displayName, p.language, p.ageYears), ('Meera R', 'en', 26));
    expect(await repo.watchProfile().first, isNotNull);

    await repo.grantConsent({ConsentPurpose.core, ConsentPurpose.reminders});
    await repo.grantConsent({ConsentPurpose.core});
    final c = (await repo.activeConsent())!;
    expect(ProfileRepository.purposesOf(c), {'core'});
    expect(c.consentVersion, currentConsentVersion);
    expect((await db.select(db.consentRecords).get()).length, 2);
    await repo.withdrawConsent();
    expect(await repo.activeConsent(), isNull);
    expect(await repo.watchActiveConsent().first, isNull);

    await repo.saveMedicalHistory(allergies: 'none', conditions: '  ');
    await repo.saveMedicalHistory(allergies: 'dust');
    final h = (await repo.medicalHistory())!;
    expect((h.allergies, h.conditions), ('dust', null));

    await repo.addContact(label: 'Husband', phone: '9000000001');
    await repo.addContact(label: 'ASHA', phone: '9000000002', isPrimary: true);
    var contacts = await repo.watchContacts().first;
    expect(contacts.first.label, 'ASHA');
    await repo.deleteContact(contacts.first.id);
    contacts = await repo.watchContacts().first;
    expect(contacts.single.label, 'Husband');

    final audit = await db.select(db.auditLogs).get();
    expect(audit.map((a) => a.entity), contains('consent_record'));
    expect(
      jsonEncode(audit.map((a) => a.toJson()).toList()),
      isNot(contains('Meera')),
      reason: 'audit log never stores personal values',
    );
  });

  test('pregnancy registration and clinician override', () async {
    final repo = PregnancyRepository(db, clock);
    expect(() => repo.register(), throwsArgumentError);
    final id = await repo.register(lmp: LocalDate(2026, 6, 18), gravida: 1);
    var p = (await repo.latest())!;
    expect(p.eddLmp, LocalDate(2027, 3, 25));
    expect(p.eddSource, 'lmp');
    await repo.setClinicianEdd(id, LocalDate(2027, 3, 20));
    p = (await repo.watchLatest().first)!;
    expect(
      (p.eddClinician, p.eddSource),
      (LocalDate(2027, 3, 20), 'clinician'),
    );
    await repo.setClinicianEdd(id, null);
    expect((await repo.latest())!.eddSource, 'lmp');
    await repo.setTdHistory(id, true);
    expect((await repo.latest())!.tdWithinThreeYears, isTrue);
    await repo.markDelivered(id, LocalDate(2027, 3, 21));
    p = (await repo.latest())!;
    expect((p.status, p.outcomeDate), ('delivered', LocalDate(2027, 3, 21)));

    clock.set(DateTime(2026, 12, 3));
    final id2 = await repo.register(eddClinician: LocalDate(2027, 5, 1));
    p = (await repo.latest())!;
    expect((p.id, p.source, p.eddLmp), (id2, 'clinician', null));
  });

  test('anc visits', () async {
    final repo = AncRepository(db, clock);
    final id = await repo.addVisit(date: LocalDate(2026, 12, 5), type: 'anc');
    await repo.addVisit(date: LocalDate(2026, 12, 3), type: 'scan', notes: 'x');
    expect((await repo.visits()).first.type, 'scan');
    await repo.updateVisit(id, date: LocalDate(2026, 12, 6), type: 'test');
    await repo.completeVisit(
      id,
      completedOn: LocalDate(2026, 12, 6),
      clinicianAdvice: 'iron',
    );
    final v = (await repo.watchVisits().first).last;
    expect(
      (v.type, v.completedDate, v.clinicianAdvice),
      ('test', LocalDate(2026, 12, 6), 'iron'),
    );
    await repo.deleteVisit(id);
    expect(await repo.visits(), hasLength(1));
  });

  test('health entries', () async {
    final repo = HealthRepository(db, clock);
    await repo.addEntry(HealthEntryType.bp, {'systolic': 120, 'diastolic': 80});
    final id = await repo.addEntry(HealthEntryType.testResult, {
      'name': 'Hb',
      'value': '11',
    }, recordedAt: DateTime(2026, 11, 1));
    final all = await repo.watchEntries().first;
    expect(all.first.type, HealthEntryType.bp);
    expect(all.first.number('systolic'), 120);
    expect(all.last.text('name'), 'Hb');
    expect(HealthEntryType.testResult.key, 'test_result');
    expect(
      await repo.watchEntries(types: {HealthEntryType.bp}).first,
      hasLength(1),
    );
    expect(
      await repo.watchEntries(since: DateTime(2026, 12, 1)).first,
      hasLength(1),
    );
    await repo.deleteEntry(id);
    expect(await repo.watchEntries().first, hasLength(1));
  });

  test('birth, child, doses, growth, milestones', () async {
    final repo = ChildRepository(db, clock);
    final childId = await repo.recordBirth(
      dateOfBirth: LocalDate(2026, 5, 2),
      gaWeeks: 35,
      gaDays: 2,
      sex: 'male',
      childName: 'Aarav',
      birthWeightGrams: 2400,
    );
    final child = (await repo.watchChildren().first).single;
    expect((child.name, child.gestationalAgeDaysAtBirth), ('Aarav', 247));
    expect(
      (await repo.birthRecord(child.birthRecordId!))!.birthWeightGrams,
      2400,
    );
    expect(await repo.children(), hasLength(1));
    await repo.setJeOffered(childId, true);
    expect((await repo.children()).single.jeOffered, isTrue);

    await repo.recordDose(
      childId: childId,
      vaccineCode: 'bcg',
      givenDate: LocalDate(2026, 5, 2),
      recordedFromCard: true,
    );
    await repo.recordDose(
      pregnancyId: 'p1',
      vaccineCode: 'td1',
      givenDate: LocalDate(2025, 10, 1),
    );
    final doses = await repo.watchDoses(childId: childId).first;
    expect(doses.single.vaccineCode, 'bcg');
    expect(
      (await repo.watchDoses(pregnancyId: 'p1').first).single.vaccineCode,
      'td1',
    );
    await repo.deleteDose(doses.single.id);
    expect(await repo.watchDoses(childId: childId).first, isEmpty);

    await repo.addGrowth(
      childId: childId,
      measuredOn: LocalDate(2026, 11, 2),
      weightKg: 7.1,
    );
    final g = (await repo.watchGrowth(childId).first).single;
    expect(g.weightKg, 7.1);
    await repo.deleteGrowth(g.id);
    expect(await repo.watchGrowth(childId).first, isEmpty);

    for (final s in ['not_yet', 'yes']) {
      await repo.setMilestone(
        childId: childId,
        code: 'm6_sit',
        status: s,
        observedOn: LocalDate(2026, 11, 2),
      );
    }
    expect((await repo.watchMilestones(childId).first).single.status, 'yes');
  });

  test('reminders and settings', () async {
    final repo = ReminderRepository(db, clock);
    final id = await repo.add(
      kind: 'custom',
      dueAt: DateTime(2026, 12, 3, 9),
      priority: 'normal',
      note: 'Iron tablet as advised',
    );
    await repo.setStatus(id, 'done');
    await repo.snooze(id, DateTime(2026, 12, 3, 10));
    final r = (await repo.watchReminders().first).single;
    expect((r.status, r.snoozedUntil), ('done', DateTime(2026, 12, 3, 10)));
    expect(await repo.reminders(), hasLength(1));
    await repo.delete(id);
    expect(await repo.reminders(), isEmpty);

    final settings = SettingsRepository(db);
    await settings.set('language', 'kn');
    await settings.set('language', 'hi');
    expect(await settings.get('language'), 'hi');
    expect(await settings.all(), {'language': 'hi'});
    expect(await settings.watchAll().first, {'language': 'hi'});
    await settings.remove('language');
    expect(await settings.get('language'), isNull);
  });

  test('privacy export and wipe', () async {
    await ProfileRepository(
      db,
      clock,
    ).saveProfile(displayName: 'Meera', language: 'en');
    await PregnancyRepository(db, clock).register(lmp: LocalDate(2026, 6, 18));
    final repo = PrivacyRepository(db, clock);
    final data = await repo.exportAll();
    expect(data['user_profiles']!.single['displayName'], 'Meera');
    expect(data['pregnancies']!.single['lmpDate'], '2026-06-18');
    expect(jsonEncode(data), isA<String>());
    expect(await repo.watchAudit().first, isNotEmpty);
    await repo.wipeAll();
    for (final t in db.allTables) {
      expect(await db.select(t).get(), isEmpty, reason: t.actualTableName);
    }
  });
}
