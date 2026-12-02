import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/repository_base.dart';

/// Health-entry types (SPEC §6).
enum HealthEntryType {
  bp,
  weight,
  symptom,
  testResult('test_result'),
  sleep,
  mood,
  hydration,
  meal;

  const HealthEntryType([this._key]);
  final String? _key;

  String get key => _key ?? name;

  static HealthEntryType fromKey(String key) =>
      values.firstWhere((v) => v.key == key);
}

class HealthEntry {
  const HealthEntry({
    required this.id,
    required this.type,
    required this.value,
    required this.recordedAt,
  });

  factory HealthEntry.fromRow(HealthEntryRow row) => HealthEntry(
    id: row.id,
    type: HealthEntryType.fromKey(row.type),
    value: jsonDecode(row.valueJson) as Map<String, Object?>,
    recordedAt: row.recordedAt,
  );

  final String id;
  final HealthEntryType type;
  final Map<String, Object?> value;
  final DateTime recordedAt;

  num? number(String key) => value[key] as num?;
  String? text(String key) => value[key] as String?;
}

class HealthRepository extends RepositoryBase {
  HealthRepository(super.db, super.clock);

  Stream<List<HealthEntry>> watchEntries({
    Set<HealthEntryType>? types,
    DateTime? since,
  }) {
    final q = db.select(db.healthEntries)
      ..where((t) {
        var e = t.deletedAt.isNull();
        if (types != null) e = e & t.type.isIn(types.map((x) => x.key));
        if (since != null) e = e & t.recordedAt.isBiggerOrEqualValue(since);
        return e;
      })
      ..orderBy([(t) => OrderingTerm.desc(t.recordedAt)]);
    return q.watch().map((rows) => rows.map(HealthEntry.fromRow).toList());
  }

  Future<String> addEntry(
    HealthEntryType type,
    Map<String, Object?> value, {
    DateTime? recordedAt,
  }) async {
    final t = now;
    final id = newId();
    await db
        .into(db.healthEntries)
        .insert(
          HealthEntriesCompanion.insert(
            id: id,
            createdAt: t,
            updatedAt: t,
            type: type.key,
            valueJson: jsonEncode(value),
            recordedAt: recordedAt ?? t,
          ),
        );
    await audit('create', 'health_entry', id);
    return id;
  }

  Future<void> deleteEntry(String id) async {
    await (db.delete(db.healthEntries)..where((t) => t.id.equals(id))).go();
    await audit('delete', 'health_entry', id);
  }
}
