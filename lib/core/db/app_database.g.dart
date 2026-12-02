// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ageYearsMeta = const VerificationMeta(
    'ageYears',
  );
  @override
  late final GeneratedColumn<int> ageYears = GeneratedColumn<int>(
    'age_years',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _districtMeta = const VerificationMeta(
    'district',
  );
  @override
  late final GeneratedColumn<String> district = GeneratedColumn<String>(
    'district',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    displayName,
    ageYears,
    district,
    state,
    language,
    phone,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('age_years')) {
      context.handle(
        _ageYearsMeta,
        ageYears.isAcceptableOrUnknown(data['age_years']!, _ageYearsMeta),
      );
    }
    if (data.containsKey('district')) {
      context.handle(
        _districtMeta,
        district.isAcceptableOrUnknown(data['district']!, _districtMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      ageYears: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age_years'],
      ),
      district: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}district'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String displayName;
  final int? ageYears;
  final String? district;
  final String? state;
  final String language;
  final String? phone;
  const UserProfileRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.displayName,
    this.ageYears,
    this.district,
    this.state,
    required this.language,
    this.phone,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || ageYears != null) {
      map['age_years'] = Variable<int>(ageYears);
    }
    if (!nullToAbsent || district != null) {
      map['district'] = Variable<String>(district);
    }
    if (!nullToAbsent || state != null) {
      map['state'] = Variable<String>(state);
    }
    map['language'] = Variable<String>(language);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      displayName: Value(displayName),
      ageYears: ageYears == null && nullToAbsent
          ? const Value.absent()
          : Value(ageYears),
      district: district == null && nullToAbsent
          ? const Value.absent()
          : Value(district),
      state: state == null && nullToAbsent
          ? const Value.absent()
          : Value(state),
      language: Value(language),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
    );
  }

  factory UserProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      displayName: serializer.fromJson<String>(json['displayName']),
      ageYears: serializer.fromJson<int?>(json['ageYears']),
      district: serializer.fromJson<String?>(json['district']),
      state: serializer.fromJson<String?>(json['state']),
      language: serializer.fromJson<String>(json['language']),
      phone: serializer.fromJson<String?>(json['phone']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'displayName': serializer.toJson<String>(displayName),
      'ageYears': serializer.toJson<int?>(ageYears),
      'district': serializer.toJson<String?>(district),
      'state': serializer.toJson<String?>(state),
      'language': serializer.toJson<String>(language),
      'phone': serializer.toJson<String?>(phone),
    };
  }

  UserProfileRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? displayName,
    Value<int?> ageYears = const Value.absent(),
    Value<String?> district = const Value.absent(),
    Value<String?> state = const Value.absent(),
    String? language,
    Value<String?> phone = const Value.absent(),
  }) => UserProfileRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    displayName: displayName ?? this.displayName,
    ageYears: ageYears.present ? ageYears.value : this.ageYears,
    district: district.present ? district.value : this.district,
    state: state.present ? state.value : this.state,
    language: language ?? this.language,
    phone: phone.present ? phone.value : this.phone,
  );
  UserProfileRow copyWithCompanion(UserProfilesCompanion data) {
    return UserProfileRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      ageYears: data.ageYears.present ? data.ageYears.value : this.ageYears,
      district: data.district.present ? data.district.value : this.district,
      state: data.state.present ? data.state.value : this.state,
      language: data.language.present ? data.language.value : this.language,
      phone: data.phone.present ? data.phone.value : this.phone,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('displayName: $displayName, ')
          ..write('ageYears: $ageYears, ')
          ..write('district: $district, ')
          ..write('state: $state, ')
          ..write('language: $language, ')
          ..write('phone: $phone')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    displayName,
    ageYears,
    district,
    state,
    language,
    phone,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.displayName == this.displayName &&
          other.ageYears == this.ageYears &&
          other.district == this.district &&
          other.state == this.state &&
          other.language == this.language &&
          other.phone == this.phone);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> displayName;
  final Value<int?> ageYears;
  final Value<String?> district;
  final Value<String?> state;
  final Value<String> language;
  final Value<String?> phone;
  final Value<int> rowid;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.displayName = const Value.absent(),
    this.ageYears = const Value.absent(),
    this.district = const Value.absent(),
    this.state = const Value.absent(),
    this.language = const Value.absent(),
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String displayName,
    this.ageYears = const Value.absent(),
    this.district = const Value.absent(),
    this.state = const Value.absent(),
    required String language,
    this.phone = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       displayName = Value(displayName),
       language = Value(language);
  static Insertable<UserProfileRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? displayName,
    Expression<int>? ageYears,
    Expression<String>? district,
    Expression<String>? state,
    Expression<String>? language,
    Expression<String>? phone,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (displayName != null) 'display_name': displayName,
      if (ageYears != null) 'age_years': ageYears,
      if (district != null) 'district': district,
      if (state != null) 'state': state,
      if (language != null) 'language': language,
      if (phone != null) 'phone': phone,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? displayName,
    Value<int?>? ageYears,
    Value<String?>? district,
    Value<String?>? state,
    Value<String>? language,
    Value<String?>? phone,
    Value<int>? rowid,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      displayName: displayName ?? this.displayName,
      ageYears: ageYears ?? this.ageYears,
      district: district ?? this.district,
      state: state ?? this.state,
      language: language ?? this.language,
      phone: phone ?? this.phone,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (ageYears.present) {
      map['age_years'] = Variable<int>(ageYears.value);
    }
    if (district.present) {
      map['district'] = Variable<String>(district.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('displayName: $displayName, ')
          ..write('ageYears: $ageYears, ')
          ..write('district: $district, ')
          ..write('state: $state, ')
          ..write('language: $language, ')
          ..write('phone: $phone, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConsentRecordsTable extends ConsentRecords
    with TableInfo<$ConsentRecordsTable, ConsentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _consentVersionMeta = const VerificationMeta(
    'consentVersion',
  );
  @override
  late final GeneratedColumn<String> consentVersion = GeneratedColumn<String>(
    'consent_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purposesMeta = const VerificationMeta(
    'purposes',
  );
  @override
  late final GeneratedColumn<String> purposes = GeneratedColumn<String>(
    'purposes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grantedAtMeta = const VerificationMeta(
    'grantedAt',
  );
  @override
  late final GeneratedColumn<DateTime> grantedAt = GeneratedColumn<DateTime>(
    'granted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _withdrawnAtMeta = const VerificationMeta(
    'withdrawnAt',
  );
  @override
  late final GeneratedColumn<DateTime> withdrawnAt = GeneratedColumn<DateTime>(
    'withdrawn_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    consentVersion,
    purposes,
    grantedAt,
    withdrawnAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consent_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConsentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('consent_version')) {
      context.handle(
        _consentVersionMeta,
        consentVersion.isAcceptableOrUnknown(
          data['consent_version']!,
          _consentVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_consentVersionMeta);
    }
    if (data.containsKey('purposes')) {
      context.handle(
        _purposesMeta,
        purposes.isAcceptableOrUnknown(data['purposes']!, _purposesMeta),
      );
    } else if (isInserting) {
      context.missing(_purposesMeta);
    }
    if (data.containsKey('granted_at')) {
      context.handle(
        _grantedAtMeta,
        grantedAt.isAcceptableOrUnknown(data['granted_at']!, _grantedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_grantedAtMeta);
    }
    if (data.containsKey('withdrawn_at')) {
      context.handle(
        _withdrawnAtMeta,
        withdrawnAt.isAcceptableOrUnknown(
          data['withdrawn_at']!,
          _withdrawnAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      consentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_version'],
      )!,
      purposes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purposes'],
      )!,
      grantedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}granted_at'],
      )!,
      withdrawnAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}withdrawn_at'],
      ),
    );
  }

  @override
  $ConsentRecordsTable createAlias(String alias) {
    return $ConsentRecordsTable(attachedDatabase, alias);
  }
}

class ConsentRow extends DataClass implements Insertable<ConsentRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String consentVersion;

  /// JSON list of purpose codes: core, reminders, sync, analytics.
  final String purposes;
  final DateTime grantedAt;
  final DateTime? withdrawnAt;
  const ConsentRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.consentVersion,
    required this.purposes,
    required this.grantedAt,
    this.withdrawnAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['consent_version'] = Variable<String>(consentVersion);
    map['purposes'] = Variable<String>(purposes);
    map['granted_at'] = Variable<DateTime>(grantedAt);
    if (!nullToAbsent || withdrawnAt != null) {
      map['withdrawn_at'] = Variable<DateTime>(withdrawnAt);
    }
    return map;
  }

  ConsentRecordsCompanion toCompanion(bool nullToAbsent) {
    return ConsentRecordsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      consentVersion: Value(consentVersion),
      purposes: Value(purposes),
      grantedAt: Value(grantedAt),
      withdrawnAt: withdrawnAt == null && nullToAbsent
          ? const Value.absent()
          : Value(withdrawnAt),
    );
  }

  factory ConsentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsentRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      consentVersion: serializer.fromJson<String>(json['consentVersion']),
      purposes: serializer.fromJson<String>(json['purposes']),
      grantedAt: serializer.fromJson<DateTime>(json['grantedAt']),
      withdrawnAt: serializer.fromJson<DateTime?>(json['withdrawnAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'consentVersion': serializer.toJson<String>(consentVersion),
      'purposes': serializer.toJson<String>(purposes),
      'grantedAt': serializer.toJson<DateTime>(grantedAt),
      'withdrawnAt': serializer.toJson<DateTime?>(withdrawnAt),
    };
  }

  ConsentRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? consentVersion,
    String? purposes,
    DateTime? grantedAt,
    Value<DateTime?> withdrawnAt = const Value.absent(),
  }) => ConsentRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    consentVersion: consentVersion ?? this.consentVersion,
    purposes: purposes ?? this.purposes,
    grantedAt: grantedAt ?? this.grantedAt,
    withdrawnAt: withdrawnAt.present ? withdrawnAt.value : this.withdrawnAt,
  );
  ConsentRow copyWithCompanion(ConsentRecordsCompanion data) {
    return ConsentRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      consentVersion: data.consentVersion.present
          ? data.consentVersion.value
          : this.consentVersion,
      purposes: data.purposes.present ? data.purposes.value : this.purposes,
      grantedAt: data.grantedAt.present ? data.grantedAt.value : this.grantedAt,
      withdrawnAt: data.withdrawnAt.present
          ? data.withdrawnAt.value
          : this.withdrawnAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('consentVersion: $consentVersion, ')
          ..write('purposes: $purposes, ')
          ..write('grantedAt: $grantedAt, ')
          ..write('withdrawnAt: $withdrawnAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    consentVersion,
    purposes,
    grantedAt,
    withdrawnAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsentRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.consentVersion == this.consentVersion &&
          other.purposes == this.purposes &&
          other.grantedAt == this.grantedAt &&
          other.withdrawnAt == this.withdrawnAt);
}

class ConsentRecordsCompanion extends UpdateCompanion<ConsentRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> consentVersion;
  final Value<String> purposes;
  final Value<DateTime> grantedAt;
  final Value<DateTime?> withdrawnAt;
  final Value<int> rowid;
  const ConsentRecordsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.consentVersion = const Value.absent(),
    this.purposes = const Value.absent(),
    this.grantedAt = const Value.absent(),
    this.withdrawnAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConsentRecordsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String consentVersion,
    required String purposes,
    required DateTime grantedAt,
    this.withdrawnAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       consentVersion = Value(consentVersion),
       purposes = Value(purposes),
       grantedAt = Value(grantedAt);
  static Insertable<ConsentRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? consentVersion,
    Expression<String>? purposes,
    Expression<DateTime>? grantedAt,
    Expression<DateTime>? withdrawnAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (consentVersion != null) 'consent_version': consentVersion,
      if (purposes != null) 'purposes': purposes,
      if (grantedAt != null) 'granted_at': grantedAt,
      if (withdrawnAt != null) 'withdrawn_at': withdrawnAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConsentRecordsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? consentVersion,
    Value<String>? purposes,
    Value<DateTime>? grantedAt,
    Value<DateTime?>? withdrawnAt,
    Value<int>? rowid,
  }) {
    return ConsentRecordsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      consentVersion: consentVersion ?? this.consentVersion,
      purposes: purposes ?? this.purposes,
      grantedAt: grantedAt ?? this.grantedAt,
      withdrawnAt: withdrawnAt ?? this.withdrawnAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (consentVersion.present) {
      map['consent_version'] = Variable<String>(consentVersion.value);
    }
    if (purposes.present) {
      map['purposes'] = Variable<String>(purposes.value);
    }
    if (grantedAt.present) {
      map['granted_at'] = Variable<DateTime>(grantedAt.value);
    }
    if (withdrawnAt.present) {
      map['withdrawn_at'] = Variable<DateTime>(withdrawnAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('consentVersion: $consentVersion, ')
          ..write('purposes: $purposes, ')
          ..write('grantedAt: $grantedAt, ')
          ..write('withdrawnAt: $withdrawnAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PregnanciesTable extends Pregnancies
    with TableInfo<$PregnanciesTable, PregnancyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PregnanciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> lmpDate =
      GeneratedColumn<String>(
        'lmp_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($PregnanciesTable.$converterlmpDaten);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> eddLmp =
      GeneratedColumn<String>(
        'edd_lmp',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($PregnanciesTable.$convertereddLmpn);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> eddClinician =
      GeneratedColumn<String>(
        'edd_clinician',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($PregnanciesTable.$convertereddCliniciann);
  static const VerificationMeta _eddSourceMeta = const VerificationMeta(
    'eddSource',
  );
  @override
  late final GeneratedColumn<String> eddSource = GeneratedColumn<String>(
    'edd_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gravidaMeta = const VerificationMeta(
    'gravida',
  );
  @override
  late final GeneratedColumn<int> gravida = GeneratedColumn<int>(
    'gravida',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paraMeta = const VerificationMeta('para');
  @override
  late final GeneratedColumn<int> para = GeneratedColumn<int>(
    'para',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ongoing'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> outcomeDate =
      GeneratedColumn<String>(
        'outcome_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($PregnanciesTable.$converteroutcomeDaten);
  static const VerificationMeta _tdWithinThreeYearsMeta =
      const VerificationMeta('tdWithinThreeYears');
  @override
  late final GeneratedColumn<bool> tdWithinThreeYears = GeneratedColumn<bool>(
    'td_within_three_years',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("td_within_three_years" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    lmpDate,
    eddLmp,
    eddClinician,
    eddSource,
    gravida,
    para,
    status,
    outcomeDate,
    tdWithinThreeYears,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pregnancies';
  @override
  VerificationContext validateIntegrity(
    Insertable<PregnancyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('edd_source')) {
      context.handle(
        _eddSourceMeta,
        eddSource.isAcceptableOrUnknown(data['edd_source']!, _eddSourceMeta),
      );
    } else if (isInserting) {
      context.missing(_eddSourceMeta);
    }
    if (data.containsKey('gravida')) {
      context.handle(
        _gravidaMeta,
        gravida.isAcceptableOrUnknown(data['gravida']!, _gravidaMeta),
      );
    }
    if (data.containsKey('para')) {
      context.handle(
        _paraMeta,
        para.isAcceptableOrUnknown(data['para']!, _paraMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('td_within_three_years')) {
      context.handle(
        _tdWithinThreeYearsMeta,
        tdWithinThreeYears.isAcceptableOrUnknown(
          data['td_within_three_years']!,
          _tdWithinThreeYearsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PregnancyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PregnancyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      lmpDate: $PregnanciesTable.$converterlmpDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}lmp_date'],
        ),
      ),
      eddLmp: $PregnanciesTable.$convertereddLmpn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}edd_lmp'],
        ),
      ),
      eddClinician: $PregnanciesTable.$convertereddCliniciann.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}edd_clinician'],
        ),
      ),
      eddSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}edd_source'],
      )!,
      gravida: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gravida'],
      ),
      para: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}para'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      outcomeDate: $PregnanciesTable.$converteroutcomeDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}outcome_date'],
        ),
      ),
      tdWithinThreeYears: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}td_within_three_years'],
      ),
    );
  }

  @override
  $PregnanciesTable createAlias(String alias) {
    return $PregnanciesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $converterlmpDate =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?> $converterlmpDaten =
      JsonTypeConverter2.asNullable($converterlmpDate);
  static JsonTypeConverter2<LocalDate, String, String> $convertereddLmp =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?> $convertereddLmpn =
      JsonTypeConverter2.asNullable($convertereddLmp);
  static JsonTypeConverter2<LocalDate, String, String> $convertereddClinician =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?>
  $convertereddCliniciann = JsonTypeConverter2.asNullable(
    $convertereddClinician,
  );
  static JsonTypeConverter2<LocalDate, String, String> $converteroutcomeDate =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?>
  $converteroutcomeDaten = JsonTypeConverter2.asNullable($converteroutcomeDate);
}

class PregnancyRow extends DataClass implements Insertable<PregnancyRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final LocalDate? lmpDate;
  final LocalDate? eddLmp;
  final LocalDate? eddClinician;

  /// lmp | clinician
  final String eddSource;
  final int? gravida;
  final int? para;

  /// ongoing | delivered | ended
  final String status;
  final LocalDate? outcomeDate;

  /// Td vaccine received in a pregnancy within the last 3 years (null = unknown).
  final bool? tdWithinThreeYears;
  const PregnancyRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    this.lmpDate,
    this.eddLmp,
    this.eddClinician,
    required this.eddSource,
    this.gravida,
    this.para,
    required this.status,
    this.outcomeDate,
    this.tdWithinThreeYears,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || lmpDate != null) {
      map['lmp_date'] = Variable<String>(
        $PregnanciesTable.$converterlmpDaten.toSql(lmpDate),
      );
    }
    if (!nullToAbsent || eddLmp != null) {
      map['edd_lmp'] = Variable<String>(
        $PregnanciesTable.$convertereddLmpn.toSql(eddLmp),
      );
    }
    if (!nullToAbsent || eddClinician != null) {
      map['edd_clinician'] = Variable<String>(
        $PregnanciesTable.$convertereddCliniciann.toSql(eddClinician),
      );
    }
    map['edd_source'] = Variable<String>(eddSource);
    if (!nullToAbsent || gravida != null) {
      map['gravida'] = Variable<int>(gravida);
    }
    if (!nullToAbsent || para != null) {
      map['para'] = Variable<int>(para);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || outcomeDate != null) {
      map['outcome_date'] = Variable<String>(
        $PregnanciesTable.$converteroutcomeDaten.toSql(outcomeDate),
      );
    }
    if (!nullToAbsent || tdWithinThreeYears != null) {
      map['td_within_three_years'] = Variable<bool>(tdWithinThreeYears);
    }
    return map;
  }

  PregnanciesCompanion toCompanion(bool nullToAbsent) {
    return PregnanciesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      lmpDate: lmpDate == null && nullToAbsent
          ? const Value.absent()
          : Value(lmpDate),
      eddLmp: eddLmp == null && nullToAbsent
          ? const Value.absent()
          : Value(eddLmp),
      eddClinician: eddClinician == null && nullToAbsent
          ? const Value.absent()
          : Value(eddClinician),
      eddSource: Value(eddSource),
      gravida: gravida == null && nullToAbsent
          ? const Value.absent()
          : Value(gravida),
      para: para == null && nullToAbsent ? const Value.absent() : Value(para),
      status: Value(status),
      outcomeDate: outcomeDate == null && nullToAbsent
          ? const Value.absent()
          : Value(outcomeDate),
      tdWithinThreeYears: tdWithinThreeYears == null && nullToAbsent
          ? const Value.absent()
          : Value(tdWithinThreeYears),
    );
  }

  factory PregnancyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PregnancyRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      lmpDate: $PregnanciesTable.$converterlmpDaten.fromJson(
        serializer.fromJson<String?>(json['lmpDate']),
      ),
      eddLmp: $PregnanciesTable.$convertereddLmpn.fromJson(
        serializer.fromJson<String?>(json['eddLmp']),
      ),
      eddClinician: $PregnanciesTable.$convertereddCliniciann.fromJson(
        serializer.fromJson<String?>(json['eddClinician']),
      ),
      eddSource: serializer.fromJson<String>(json['eddSource']),
      gravida: serializer.fromJson<int?>(json['gravida']),
      para: serializer.fromJson<int?>(json['para']),
      status: serializer.fromJson<String>(json['status']),
      outcomeDate: $PregnanciesTable.$converteroutcomeDaten.fromJson(
        serializer.fromJson<String?>(json['outcomeDate']),
      ),
      tdWithinThreeYears: serializer.fromJson<bool?>(
        json['tdWithinThreeYears'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'lmpDate': serializer.toJson<String?>(
        $PregnanciesTable.$converterlmpDaten.toJson(lmpDate),
      ),
      'eddLmp': serializer.toJson<String?>(
        $PregnanciesTable.$convertereddLmpn.toJson(eddLmp),
      ),
      'eddClinician': serializer.toJson<String?>(
        $PregnanciesTable.$convertereddCliniciann.toJson(eddClinician),
      ),
      'eddSource': serializer.toJson<String>(eddSource),
      'gravida': serializer.toJson<int?>(gravida),
      'para': serializer.toJson<int?>(para),
      'status': serializer.toJson<String>(status),
      'outcomeDate': serializer.toJson<String?>(
        $PregnanciesTable.$converteroutcomeDaten.toJson(outcomeDate),
      ),
      'tdWithinThreeYears': serializer.toJson<bool?>(tdWithinThreeYears),
    };
  }

  PregnancyRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    Value<LocalDate?> lmpDate = const Value.absent(),
    Value<LocalDate?> eddLmp = const Value.absent(),
    Value<LocalDate?> eddClinician = const Value.absent(),
    String? eddSource,
    Value<int?> gravida = const Value.absent(),
    Value<int?> para = const Value.absent(),
    String? status,
    Value<LocalDate?> outcomeDate = const Value.absent(),
    Value<bool?> tdWithinThreeYears = const Value.absent(),
  }) => PregnancyRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    lmpDate: lmpDate.present ? lmpDate.value : this.lmpDate,
    eddLmp: eddLmp.present ? eddLmp.value : this.eddLmp,
    eddClinician: eddClinician.present ? eddClinician.value : this.eddClinician,
    eddSource: eddSource ?? this.eddSource,
    gravida: gravida.present ? gravida.value : this.gravida,
    para: para.present ? para.value : this.para,
    status: status ?? this.status,
    outcomeDate: outcomeDate.present ? outcomeDate.value : this.outcomeDate,
    tdWithinThreeYears: tdWithinThreeYears.present
        ? tdWithinThreeYears.value
        : this.tdWithinThreeYears,
  );
  PregnancyRow copyWithCompanion(PregnanciesCompanion data) {
    return PregnancyRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      lmpDate: data.lmpDate.present ? data.lmpDate.value : this.lmpDate,
      eddLmp: data.eddLmp.present ? data.eddLmp.value : this.eddLmp,
      eddClinician: data.eddClinician.present
          ? data.eddClinician.value
          : this.eddClinician,
      eddSource: data.eddSource.present ? data.eddSource.value : this.eddSource,
      gravida: data.gravida.present ? data.gravida.value : this.gravida,
      para: data.para.present ? data.para.value : this.para,
      status: data.status.present ? data.status.value : this.status,
      outcomeDate: data.outcomeDate.present
          ? data.outcomeDate.value
          : this.outcomeDate,
      tdWithinThreeYears: data.tdWithinThreeYears.present
          ? data.tdWithinThreeYears.value
          : this.tdWithinThreeYears,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PregnancyRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('lmpDate: $lmpDate, ')
          ..write('eddLmp: $eddLmp, ')
          ..write('eddClinician: $eddClinician, ')
          ..write('eddSource: $eddSource, ')
          ..write('gravida: $gravida, ')
          ..write('para: $para, ')
          ..write('status: $status, ')
          ..write('outcomeDate: $outcomeDate, ')
          ..write('tdWithinThreeYears: $tdWithinThreeYears')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    lmpDate,
    eddLmp,
    eddClinician,
    eddSource,
    gravida,
    para,
    status,
    outcomeDate,
    tdWithinThreeYears,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PregnancyRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.lmpDate == this.lmpDate &&
          other.eddLmp == this.eddLmp &&
          other.eddClinician == this.eddClinician &&
          other.eddSource == this.eddSource &&
          other.gravida == this.gravida &&
          other.para == this.para &&
          other.status == this.status &&
          other.outcomeDate == this.outcomeDate &&
          other.tdWithinThreeYears == this.tdWithinThreeYears);
}

class PregnanciesCompanion extends UpdateCompanion<PregnancyRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<LocalDate?> lmpDate;
  final Value<LocalDate?> eddLmp;
  final Value<LocalDate?> eddClinician;
  final Value<String> eddSource;
  final Value<int?> gravida;
  final Value<int?> para;
  final Value<String> status;
  final Value<LocalDate?> outcomeDate;
  final Value<bool?> tdWithinThreeYears;
  final Value<int> rowid;
  const PregnanciesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.lmpDate = const Value.absent(),
    this.eddLmp = const Value.absent(),
    this.eddClinician = const Value.absent(),
    this.eddSource = const Value.absent(),
    this.gravida = const Value.absent(),
    this.para = const Value.absent(),
    this.status = const Value.absent(),
    this.outcomeDate = const Value.absent(),
    this.tdWithinThreeYears = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PregnanciesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.lmpDate = const Value.absent(),
    this.eddLmp = const Value.absent(),
    this.eddClinician = const Value.absent(),
    required String eddSource,
    this.gravida = const Value.absent(),
    this.para = const Value.absent(),
    this.status = const Value.absent(),
    this.outcomeDate = const Value.absent(),
    this.tdWithinThreeYears = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       eddSource = Value(eddSource);
  static Insertable<PregnancyRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? lmpDate,
    Expression<String>? eddLmp,
    Expression<String>? eddClinician,
    Expression<String>? eddSource,
    Expression<int>? gravida,
    Expression<int>? para,
    Expression<String>? status,
    Expression<String>? outcomeDate,
    Expression<bool>? tdWithinThreeYears,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (lmpDate != null) 'lmp_date': lmpDate,
      if (eddLmp != null) 'edd_lmp': eddLmp,
      if (eddClinician != null) 'edd_clinician': eddClinician,
      if (eddSource != null) 'edd_source': eddSource,
      if (gravida != null) 'gravida': gravida,
      if (para != null) 'para': para,
      if (status != null) 'status': status,
      if (outcomeDate != null) 'outcome_date': outcomeDate,
      if (tdWithinThreeYears != null)
        'td_within_three_years': tdWithinThreeYears,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PregnanciesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<LocalDate?>? lmpDate,
    Value<LocalDate?>? eddLmp,
    Value<LocalDate?>? eddClinician,
    Value<String>? eddSource,
    Value<int?>? gravida,
    Value<int?>? para,
    Value<String>? status,
    Value<LocalDate?>? outcomeDate,
    Value<bool?>? tdWithinThreeYears,
    Value<int>? rowid,
  }) {
    return PregnanciesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      lmpDate: lmpDate ?? this.lmpDate,
      eddLmp: eddLmp ?? this.eddLmp,
      eddClinician: eddClinician ?? this.eddClinician,
      eddSource: eddSource ?? this.eddSource,
      gravida: gravida ?? this.gravida,
      para: para ?? this.para,
      status: status ?? this.status,
      outcomeDate: outcomeDate ?? this.outcomeDate,
      tdWithinThreeYears: tdWithinThreeYears ?? this.tdWithinThreeYears,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (lmpDate.present) {
      map['lmp_date'] = Variable<String>(
        $PregnanciesTable.$converterlmpDaten.toSql(lmpDate.value),
      );
    }
    if (eddLmp.present) {
      map['edd_lmp'] = Variable<String>(
        $PregnanciesTable.$convertereddLmpn.toSql(eddLmp.value),
      );
    }
    if (eddClinician.present) {
      map['edd_clinician'] = Variable<String>(
        $PregnanciesTable.$convertereddCliniciann.toSql(eddClinician.value),
      );
    }
    if (eddSource.present) {
      map['edd_source'] = Variable<String>(eddSource.value);
    }
    if (gravida.present) {
      map['gravida'] = Variable<int>(gravida.value);
    }
    if (para.present) {
      map['para'] = Variable<int>(para.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (outcomeDate.present) {
      map['outcome_date'] = Variable<String>(
        $PregnanciesTable.$converteroutcomeDaten.toSql(outcomeDate.value),
      );
    }
    if (tdWithinThreeYears.present) {
      map['td_within_three_years'] = Variable<bool>(tdWithinThreeYears.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PregnanciesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('lmpDate: $lmpDate, ')
          ..write('eddLmp: $eddLmp, ')
          ..write('eddClinician: $eddClinician, ')
          ..write('eddSource: $eddSource, ')
          ..write('gravida: $gravida, ')
          ..write('para: $para, ')
          ..write('status: $status, ')
          ..write('outcomeDate: $outcomeDate, ')
          ..write('tdWithinThreeYears: $tdWithinThreeYears, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicalHistoriesTable extends MedicalHistories
    with TableInfo<$MedicalHistoriesTable, MedicalHistoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicalHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _conditionsMeta = const VerificationMeta(
    'conditions',
  );
  @override
  late final GeneratedColumn<String> conditions = GeneratedColumn<String>(
    'conditions',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reportedMedicinesMeta = const VerificationMeta(
    'reportedMedicines',
  );
  @override
  late final GeneratedColumn<String> reportedMedicines =
      GeneratedColumn<String>(
        'reported_medicines',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _previousComplicationsMeta =
      const VerificationMeta('previousComplications');
  @override
  late final GeneratedColumn<String> previousComplications =
      GeneratedColumn<String>(
        'previous_complications',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    conditions,
    allergies,
    reportedMedicines,
    previousComplications,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medical_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicalHistoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('conditions')) {
      context.handle(
        _conditionsMeta,
        conditions.isAcceptableOrUnknown(data['conditions']!, _conditionsMeta),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('reported_medicines')) {
      context.handle(
        _reportedMedicinesMeta,
        reportedMedicines.isAcceptableOrUnknown(
          data['reported_medicines']!,
          _reportedMedicinesMeta,
        ),
      );
    }
    if (data.containsKey('previous_complications')) {
      context.handle(
        _previousComplicationsMeta,
        previousComplications.isAcceptableOrUnknown(
          data['previous_complications']!,
          _previousComplicationsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicalHistoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicalHistoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      conditions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}conditions'],
      ),
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      ),
      reportedMedicines: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reported_medicines'],
      ),
      previousComplications: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_complications'],
      ),
    );
  }

  @override
  $MedicalHistoriesTable createAlias(String alias) {
    return $MedicalHistoriesTable(attachedDatabase, alias);
  }
}

class MedicalHistoryRow extends DataClass
    implements Insertable<MedicalHistoryRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String? conditions;
  final String? allergies;
  final String? reportedMedicines;
  final String? previousComplications;
  const MedicalHistoryRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    this.conditions,
    this.allergies,
    this.reportedMedicines,
    this.previousComplications,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || conditions != null) {
      map['conditions'] = Variable<String>(conditions);
    }
    if (!nullToAbsent || allergies != null) {
      map['allergies'] = Variable<String>(allergies);
    }
    if (!nullToAbsent || reportedMedicines != null) {
      map['reported_medicines'] = Variable<String>(reportedMedicines);
    }
    if (!nullToAbsent || previousComplications != null) {
      map['previous_complications'] = Variable<String>(previousComplications);
    }
    return map;
  }

  MedicalHistoriesCompanion toCompanion(bool nullToAbsent) {
    return MedicalHistoriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      conditions: conditions == null && nullToAbsent
          ? const Value.absent()
          : Value(conditions),
      allergies: allergies == null && nullToAbsent
          ? const Value.absent()
          : Value(allergies),
      reportedMedicines: reportedMedicines == null && nullToAbsent
          ? const Value.absent()
          : Value(reportedMedicines),
      previousComplications: previousComplications == null && nullToAbsent
          ? const Value.absent()
          : Value(previousComplications),
    );
  }

  factory MedicalHistoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicalHistoryRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      conditions: serializer.fromJson<String?>(json['conditions']),
      allergies: serializer.fromJson<String?>(json['allergies']),
      reportedMedicines: serializer.fromJson<String?>(
        json['reportedMedicines'],
      ),
      previousComplications: serializer.fromJson<String?>(
        json['previousComplications'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'conditions': serializer.toJson<String?>(conditions),
      'allergies': serializer.toJson<String?>(allergies),
      'reportedMedicines': serializer.toJson<String?>(reportedMedicines),
      'previousComplications': serializer.toJson<String?>(
        previousComplications,
      ),
    };
  }

  MedicalHistoryRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    Value<String?> conditions = const Value.absent(),
    Value<String?> allergies = const Value.absent(),
    Value<String?> reportedMedicines = const Value.absent(),
    Value<String?> previousComplications = const Value.absent(),
  }) => MedicalHistoryRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    conditions: conditions.present ? conditions.value : this.conditions,
    allergies: allergies.present ? allergies.value : this.allergies,
    reportedMedicines: reportedMedicines.present
        ? reportedMedicines.value
        : this.reportedMedicines,
    previousComplications: previousComplications.present
        ? previousComplications.value
        : this.previousComplications,
  );
  MedicalHistoryRow copyWithCompanion(MedicalHistoriesCompanion data) {
    return MedicalHistoryRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      conditions: data.conditions.present
          ? data.conditions.value
          : this.conditions,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      reportedMedicines: data.reportedMedicines.present
          ? data.reportedMedicines.value
          : this.reportedMedicines,
      previousComplications: data.previousComplications.present
          ? data.previousComplications.value
          : this.previousComplications,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicalHistoryRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('conditions: $conditions, ')
          ..write('allergies: $allergies, ')
          ..write('reportedMedicines: $reportedMedicines, ')
          ..write('previousComplications: $previousComplications')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    conditions,
    allergies,
    reportedMedicines,
    previousComplications,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicalHistoryRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.conditions == this.conditions &&
          other.allergies == this.allergies &&
          other.reportedMedicines == this.reportedMedicines &&
          other.previousComplications == this.previousComplications);
}

class MedicalHistoriesCompanion extends UpdateCompanion<MedicalHistoryRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String?> conditions;
  final Value<String?> allergies;
  final Value<String?> reportedMedicines;
  final Value<String?> previousComplications;
  final Value<int> rowid;
  const MedicalHistoriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.conditions = const Value.absent(),
    this.allergies = const Value.absent(),
    this.reportedMedicines = const Value.absent(),
    this.previousComplications = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicalHistoriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.conditions = const Value.absent(),
    this.allergies = const Value.absent(),
    this.reportedMedicines = const Value.absent(),
    this.previousComplications = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MedicalHistoryRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? conditions,
    Expression<String>? allergies,
    Expression<String>? reportedMedicines,
    Expression<String>? previousComplications,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (conditions != null) 'conditions': conditions,
      if (allergies != null) 'allergies': allergies,
      if (reportedMedicines != null) 'reported_medicines': reportedMedicines,
      if (previousComplications != null)
        'previous_complications': previousComplications,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicalHistoriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String?>? conditions,
    Value<String?>? allergies,
    Value<String?>? reportedMedicines,
    Value<String?>? previousComplications,
    Value<int>? rowid,
  }) {
    return MedicalHistoriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      conditions: conditions ?? this.conditions,
      allergies: allergies ?? this.allergies,
      reportedMedicines: reportedMedicines ?? this.reportedMedicines,
      previousComplications:
          previousComplications ?? this.previousComplications,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (conditions.present) {
      map['conditions'] = Variable<String>(conditions.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (reportedMedicines.present) {
      map['reported_medicines'] = Variable<String>(reportedMedicines.value);
    }
    if (previousComplications.present) {
      map['previous_complications'] = Variable<String>(
        previousComplications.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicalHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('conditions: $conditions, ')
          ..write('allergies: $allergies, ')
          ..write('reportedMedicines: $reportedMedicines, ')
          ..write('previousComplications: $previousComplications, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AncVisitsTable extends AncVisits
    with TableInfo<$AncVisitsTable, AncVisitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AncVisitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> scheduledDate =
      GeneratedColumn<String>(
        'scheduled_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($AncVisitsTable.$converterscheduledDate);
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String>
  completedDate = GeneratedColumn<String>(
    'completed_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<LocalDate?>($AncVisitsTable.$convertercompletedDaten);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clinicianAdviceMeta = const VerificationMeta(
    'clinicianAdvice',
  );
  @override
  late final GeneratedColumn<String> clinicianAdvice = GeneratedColumn<String>(
    'clinician_advice',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    scheduledDate,
    completedDate,
    type,
    notes,
    clinicianAdvice,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anc_visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<AncVisitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('clinician_advice')) {
      context.handle(
        _clinicianAdviceMeta,
        clinicianAdvice.isAcceptableOrUnknown(
          data['clinician_advice']!,
          _clinicianAdviceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AncVisitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AncVisitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      scheduledDate: $AncVisitsTable.$converterscheduledDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}scheduled_date'],
        )!,
      ),
      completedDate: $AncVisitsTable.$convertercompletedDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}completed_date'],
        ),
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      clinicianAdvice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinician_advice'],
      ),
    );
  }

  @override
  $AncVisitsTable createAlias(String alias) {
    return $AncVisitsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $converterscheduledDate =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate, String, String> $convertercompletedDate =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?>
  $convertercompletedDaten = JsonTypeConverter2.asNullable(
    $convertercompletedDate,
  );
}

class AncVisitRow extends DataClass implements Insertable<AncVisitRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final LocalDate scheduledDate;
  final LocalDate? completedDate;

  /// anc | pnc | test | scan | other — or an anc_schedule code.
  final String type;
  final String? notes;
  final String? clinicianAdvice;
  const AncVisitRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.scheduledDate,
    this.completedDate,
    required this.type,
    this.notes,
    this.clinicianAdvice,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    {
      map['scheduled_date'] = Variable<String>(
        $AncVisitsTable.$converterscheduledDate.toSql(scheduledDate),
      );
    }
    if (!nullToAbsent || completedDate != null) {
      map['completed_date'] = Variable<String>(
        $AncVisitsTable.$convertercompletedDaten.toSql(completedDate),
      );
    }
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || clinicianAdvice != null) {
      map['clinician_advice'] = Variable<String>(clinicianAdvice);
    }
    return map;
  }

  AncVisitsCompanion toCompanion(bool nullToAbsent) {
    return AncVisitsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      scheduledDate: Value(scheduledDate),
      completedDate: completedDate == null && nullToAbsent
          ? const Value.absent()
          : Value(completedDate),
      type: Value(type),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      clinicianAdvice: clinicianAdvice == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicianAdvice),
    );
  }

  factory AncVisitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AncVisitRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      scheduledDate: $AncVisitsTable.$converterscheduledDate.fromJson(
        serializer.fromJson<String>(json['scheduledDate']),
      ),
      completedDate: $AncVisitsTable.$convertercompletedDaten.fromJson(
        serializer.fromJson<String?>(json['completedDate']),
      ),
      type: serializer.fromJson<String>(json['type']),
      notes: serializer.fromJson<String?>(json['notes']),
      clinicianAdvice: serializer.fromJson<String?>(json['clinicianAdvice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'scheduledDate': serializer.toJson<String>(
        $AncVisitsTable.$converterscheduledDate.toJson(scheduledDate),
      ),
      'completedDate': serializer.toJson<String?>(
        $AncVisitsTable.$convertercompletedDaten.toJson(completedDate),
      ),
      'type': serializer.toJson<String>(type),
      'notes': serializer.toJson<String?>(notes),
      'clinicianAdvice': serializer.toJson<String?>(clinicianAdvice),
    };
  }

  AncVisitRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    LocalDate? scheduledDate,
    Value<LocalDate?> completedDate = const Value.absent(),
    String? type,
    Value<String?> notes = const Value.absent(),
    Value<String?> clinicianAdvice = const Value.absent(),
  }) => AncVisitRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    scheduledDate: scheduledDate ?? this.scheduledDate,
    completedDate: completedDate.present
        ? completedDate.value
        : this.completedDate,
    type: type ?? this.type,
    notes: notes.present ? notes.value : this.notes,
    clinicianAdvice: clinicianAdvice.present
        ? clinicianAdvice.value
        : this.clinicianAdvice,
  );
  AncVisitRow copyWithCompanion(AncVisitsCompanion data) {
    return AncVisitRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      scheduledDate: data.scheduledDate.present
          ? data.scheduledDate.value
          : this.scheduledDate,
      completedDate: data.completedDate.present
          ? data.completedDate.value
          : this.completedDate,
      type: data.type.present ? data.type.value : this.type,
      notes: data.notes.present ? data.notes.value : this.notes,
      clinicianAdvice: data.clinicianAdvice.present
          ? data.clinicianAdvice.value
          : this.clinicianAdvice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AncVisitRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('completedDate: $completedDate, ')
          ..write('type: $type, ')
          ..write('notes: $notes, ')
          ..write('clinicianAdvice: $clinicianAdvice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    scheduledDate,
    completedDate,
    type,
    notes,
    clinicianAdvice,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AncVisitRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.scheduledDate == this.scheduledDate &&
          other.completedDate == this.completedDate &&
          other.type == this.type &&
          other.notes == this.notes &&
          other.clinicianAdvice == this.clinicianAdvice);
}

class AncVisitsCompanion extends UpdateCompanion<AncVisitRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<LocalDate> scheduledDate;
  final Value<LocalDate?> completedDate;
  final Value<String> type;
  final Value<String?> notes;
  final Value<String?> clinicianAdvice;
  final Value<int> rowid;
  const AncVisitsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.scheduledDate = const Value.absent(),
    this.completedDate = const Value.absent(),
    this.type = const Value.absent(),
    this.notes = const Value.absent(),
    this.clinicianAdvice = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AncVisitsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required LocalDate scheduledDate,
    this.completedDate = const Value.absent(),
    required String type,
    this.notes = const Value.absent(),
    this.clinicianAdvice = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       scheduledDate = Value(scheduledDate),
       type = Value(type);
  static Insertable<AncVisitRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? scheduledDate,
    Expression<String>? completedDate,
    Expression<String>? type,
    Expression<String>? notes,
    Expression<String>? clinicianAdvice,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (scheduledDate != null) 'scheduled_date': scheduledDate,
      if (completedDate != null) 'completed_date': completedDate,
      if (type != null) 'type': type,
      if (notes != null) 'notes': notes,
      if (clinicianAdvice != null) 'clinician_advice': clinicianAdvice,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AncVisitsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<LocalDate>? scheduledDate,
    Value<LocalDate?>? completedDate,
    Value<String>? type,
    Value<String?>? notes,
    Value<String?>? clinicianAdvice,
    Value<int>? rowid,
  }) {
    return AncVisitsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      completedDate: completedDate ?? this.completedDate,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      clinicianAdvice: clinicianAdvice ?? this.clinicianAdvice,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (scheduledDate.present) {
      map['scheduled_date'] = Variable<String>(
        $AncVisitsTable.$converterscheduledDate.toSql(scheduledDate.value),
      );
    }
    if (completedDate.present) {
      map['completed_date'] = Variable<String>(
        $AncVisitsTable.$convertercompletedDaten.toSql(completedDate.value),
      );
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (clinicianAdvice.present) {
      map['clinician_advice'] = Variable<String>(clinicianAdvice.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AncVisitsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('completedDate: $completedDate, ')
          ..write('type: $type, ')
          ..write('notes: $notes, ')
          ..write('clinicianAdvice: $clinicianAdvice, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthEntriesTable extends HealthEntries
    with TableInfo<$HealthEntriesTable, HealthEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  @override
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    type,
    valueJson,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valueJsonMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $HealthEntriesTable createAlias(String alias) {
    return $HealthEntriesTable(attachedDatabase, alias);
  }
}

class HealthEntryRow extends DataClass implements Insertable<HealthEntryRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;

  /// bp | weight | symptom | test_result | sleep | mood | hydration | meal
  final String type;
  final String valueJson;
  final DateTime recordedAt;
  const HealthEntryRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.type,
    required this.valueJson,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['type'] = Variable<String>(type);
    map['value_json'] = Variable<String>(valueJson);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  HealthEntriesCompanion toCompanion(bool nullToAbsent) {
    return HealthEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      type: Value(type),
      valueJson: Value(valueJson),
      recordedAt: Value(recordedAt),
    );
  }

  factory HealthEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthEntryRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      type: serializer.fromJson<String>(json['type']),
      valueJson: serializer.fromJson<String>(json['valueJson']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'type': serializer.toJson<String>(type),
      'valueJson': serializer.toJson<String>(valueJson),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  HealthEntryRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? type,
    String? valueJson,
    DateTime? recordedAt,
  }) => HealthEntryRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    type: type ?? this.type,
    valueJson: valueJson ?? this.valueJson,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  HealthEntryRow copyWithCompanion(HealthEntriesCompanion data) {
    return HealthEntryRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      type: data.type.present ? data.type.value : this.type,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthEntryRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('type: $type, ')
          ..write('valueJson: $valueJson, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    type,
    valueJson,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthEntryRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.type == this.type &&
          other.valueJson == this.valueJson &&
          other.recordedAt == this.recordedAt);
}

class HealthEntriesCompanion extends UpdateCompanion<HealthEntryRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> type;
  final Value<String> valueJson;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const HealthEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.type = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthEntriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String type,
    required String valueJson,
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       type = Value(type),
       valueJson = Value(valueJson),
       recordedAt = Value(recordedAt);
  static Insertable<HealthEntryRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? type,
    Expression<String>? valueJson,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (type != null) 'type': type,
      if (valueJson != null) 'value_json': valueJson,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? type,
    Value<String>? valueJson,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return HealthEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      type: type ?? this.type,
      valueJson: valueJson ?? this.valueJson,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('type: $type, ')
          ..write('valueJson: $valueJson, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RemindersTable extends Reminders
    with TableInfo<$RemindersTable, ReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<DateTime> dueAt = GeneratedColumn<DateTime>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _snoozedUntilMeta = const VerificationMeta(
    'snoozedUntil',
  );
  @override
  late final GeneratedColumn<DateTime> snoozedUntil = GeneratedColumn<DateTime>(
    'snoozed_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    kind,
    refId,
    dueAt,
    priority,
    status,
    snoozedUntil,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    } else if (isInserting) {
      context.missing(_priorityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('snoozed_until')) {
      context.handle(
        _snoozedUntilMeta,
        snoozedUntil.isAcceptableOrUnknown(
          data['snoozed_until']!,
          _snoozedUntilMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}due_at'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      snoozedUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}snoozed_until'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $RemindersTable createAlias(String alias) {
    return $RemindersTable(attachedDatabase, alias);
  }
}

class ReminderRow extends DataClass implements Insertable<ReminderRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String kind;
  final String? refId;
  final DateTime dueAt;

  /// critical | normal | low
  final String priority;

  /// pending | done | dismissed
  final String status;
  final DateTime? snoozedUntil;

  /// Free text for user-created reminders (e.g. a medicine the clinician advised).
  final String? note;
  const ReminderRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.kind,
    this.refId,
    required this.dueAt,
    required this.priority,
    required this.status,
    this.snoozedUntil,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    map['due_at'] = Variable<DateTime>(dueAt);
    map['priority'] = Variable<String>(priority);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || snoozedUntil != null) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  RemindersCompanion toCompanion(bool nullToAbsent) {
    return RemindersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      kind: Value(kind),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
      dueAt: Value(dueAt),
      priority: Value(priority),
      status: Value(status),
      snoozedUntil: snoozedUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(snoozedUntil),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory ReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      kind: serializer.fromJson<String>(json['kind']),
      refId: serializer.fromJson<String?>(json['refId']),
      dueAt: serializer.fromJson<DateTime>(json['dueAt']),
      priority: serializer.fromJson<String>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      snoozedUntil: serializer.fromJson<DateTime?>(json['snoozedUntil']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'kind': serializer.toJson<String>(kind),
      'refId': serializer.toJson<String?>(refId),
      'dueAt': serializer.toJson<DateTime>(dueAt),
      'priority': serializer.toJson<String>(priority),
      'status': serializer.toJson<String>(status),
      'snoozedUntil': serializer.toJson<DateTime?>(snoozedUntil),
      'note': serializer.toJson<String?>(note),
    };
  }

  ReminderRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? kind,
    Value<String?> refId = const Value.absent(),
    DateTime? dueAt,
    String? priority,
    String? status,
    Value<DateTime?> snoozedUntil = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => ReminderRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    kind: kind ?? this.kind,
    refId: refId.present ? refId.value : this.refId,
    dueAt: dueAt ?? this.dueAt,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    snoozedUntil: snoozedUntil.present ? snoozedUntil.value : this.snoozedUntil,
    note: note.present ? note.value : this.note,
  );
  ReminderRow copyWithCompanion(RemindersCompanion data) {
    return ReminderRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      kind: data.kind.present ? data.kind.value : this.kind,
      refId: data.refId.present ? data.refId.value : this.refId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      snoozedUntil: data.snoozedUntil.present
          ? data.snoozedUntil.value
          : this.snoozedUntil,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('kind: $kind, ')
          ..write('refId: $refId, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    kind,
    refId,
    dueAt,
    priority,
    status,
    snoozedUntil,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.kind == this.kind &&
          other.refId == this.refId &&
          other.dueAt == this.dueAt &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.snoozedUntil == this.snoozedUntil &&
          other.note == this.note);
}

class RemindersCompanion extends UpdateCompanion<ReminderRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> kind;
  final Value<String?> refId;
  final Value<DateTime> dueAt;
  final Value<String> priority;
  final Value<String> status;
  final Value<DateTime?> snoozedUntil;
  final Value<String?> note;
  final Value<int> rowid;
  const RemindersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.kind = const Value.absent(),
    this.refId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RemindersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String kind,
    this.refId = const Value.absent(),
    required DateTime dueAt,
    required String priority,
    this.status = const Value.absent(),
    this.snoozedUntil = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       kind = Value(kind),
       dueAt = Value(dueAt),
       priority = Value(priority);
  static Insertable<ReminderRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? kind,
    Expression<String>? refId,
    Expression<DateTime>? dueAt,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<DateTime>? snoozedUntil,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (kind != null) 'kind': kind,
      if (refId != null) 'ref_id': refId,
      if (dueAt != null) 'due_at': dueAt,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (snoozedUntil != null) 'snoozed_until': snoozedUntil,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RemindersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? kind,
    Value<String?>? refId,
    Value<DateTime>? dueAt,
    Value<String>? priority,
    Value<String>? status,
    Value<DateTime?>? snoozedUntil,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return RemindersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      kind: kind ?? this.kind,
      refId: refId ?? this.refId,
      dueAt: dueAt ?? this.dueAt,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      snoozedUntil: snoozedUntil ?? this.snoozedUntil,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<DateTime>(dueAt.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (snoozedUntil.present) {
      map['snoozed_until'] = Variable<DateTime>(snoozedUntil.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RemindersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('kind: $kind, ')
          ..write('refId: $refId, ')
          ..write('dueAt: $dueAt, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('snoozedUntil: $snoozedUntil, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BirthRecordsTable extends BirthRecords
    with TableInfo<$BirthRecordsTable, BirthRecordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BirthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> dateOfBirth =
      GeneratedColumn<String>(
        'date_of_birth',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($BirthRecordsTable.$converterdateOfBirth);
  static const VerificationMeta _gestationalAgeWeeksAtBirthMeta =
      const VerificationMeta('gestationalAgeWeeksAtBirth');
  @override
  late final GeneratedColumn<int> gestationalAgeWeeksAtBirth =
      GeneratedColumn<int>(
        'gestational_age_weeks_at_birth',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _gestationalAgeDaysAtBirthMeta =
      const VerificationMeta('gestationalAgeDaysAtBirth');
  @override
  late final GeneratedColumn<int> gestationalAgeDaysAtBirth =
      GeneratedColumn<int>(
        'gestational_age_days_at_birth',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _birthWeightGramsMeta = const VerificationMeta(
    'birthWeightGrams',
  );
  @override
  late final GeneratedColumn<int> birthWeightGrams = GeneratedColumn<int>(
    'birth_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deliveryPlaceMeta = const VerificationMeta(
    'deliveryPlace',
  );
  @override
  late final GeneratedColumn<String> deliveryPlace = GeneratedColumn<String>(
    'delivery_place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deliveryTypeMeta = const VerificationMeta(
    'deliveryType',
  );
  @override
  late final GeneratedColumn<String> deliveryType = GeneratedColumn<String>(
    'delivery_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    dateOfBirth,
    gestationalAgeWeeksAtBirth,
    gestationalAgeDaysAtBirth,
    birthWeightGrams,
    sex,
    deliveryPlace,
    deliveryType,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'birth_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<BirthRecordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('gestational_age_weeks_at_birth')) {
      context.handle(
        _gestationalAgeWeeksAtBirthMeta,
        gestationalAgeWeeksAtBirth.isAcceptableOrUnknown(
          data['gestational_age_weeks_at_birth']!,
          _gestationalAgeWeeksAtBirthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gestationalAgeWeeksAtBirthMeta);
    }
    if (data.containsKey('gestational_age_days_at_birth')) {
      context.handle(
        _gestationalAgeDaysAtBirthMeta,
        gestationalAgeDaysAtBirth.isAcceptableOrUnknown(
          data['gestational_age_days_at_birth']!,
          _gestationalAgeDaysAtBirthMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gestationalAgeDaysAtBirthMeta);
    }
    if (data.containsKey('birth_weight_grams')) {
      context.handle(
        _birthWeightGramsMeta,
        birthWeightGrams.isAcceptableOrUnknown(
          data['birth_weight_grams']!,
          _birthWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    } else if (isInserting) {
      context.missing(_sexMeta);
    }
    if (data.containsKey('delivery_place')) {
      context.handle(
        _deliveryPlaceMeta,
        deliveryPlace.isAcceptableOrUnknown(
          data['delivery_place']!,
          _deliveryPlaceMeta,
        ),
      );
    }
    if (data.containsKey('delivery_type')) {
      context.handle(
        _deliveryTypeMeta,
        deliveryType.isAcceptableOrUnknown(
          data['delivery_type']!,
          _deliveryTypeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BirthRecordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BirthRecordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      dateOfBirth: $BirthRecordsTable.$converterdateOfBirth.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date_of_birth'],
        )!,
      ),
      gestationalAgeWeeksAtBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestational_age_weeks_at_birth'],
      )!,
      gestationalAgeDaysAtBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestational_age_days_at_birth'],
      )!,
      birthWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_weight_grams'],
      ),
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      deliveryPlace: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_place'],
      ),
      deliveryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_type'],
      ),
    );
  }

  @override
  $BirthRecordsTable createAlias(String alias) {
    return $BirthRecordsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $converterdateOfBirth =
      const LocalDateConverter();
}

class BirthRecordRow extends DataClass implements Insertable<BirthRecordRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final LocalDate dateOfBirth;
  final int gestationalAgeWeeksAtBirth;
  final int gestationalAgeDaysAtBirth;
  final int? birthWeightGrams;

  /// female | male | other
  final String sex;
  final String? deliveryPlace;
  final String? deliveryType;
  const BirthRecordRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.dateOfBirth,
    required this.gestationalAgeWeeksAtBirth,
    required this.gestationalAgeDaysAtBirth,
    this.birthWeightGrams,
    required this.sex,
    this.deliveryPlace,
    this.deliveryType,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    {
      map['date_of_birth'] = Variable<String>(
        $BirthRecordsTable.$converterdateOfBirth.toSql(dateOfBirth),
      );
    }
    map['gestational_age_weeks_at_birth'] = Variable<int>(
      gestationalAgeWeeksAtBirth,
    );
    map['gestational_age_days_at_birth'] = Variable<int>(
      gestationalAgeDaysAtBirth,
    );
    if (!nullToAbsent || birthWeightGrams != null) {
      map['birth_weight_grams'] = Variable<int>(birthWeightGrams);
    }
    map['sex'] = Variable<String>(sex);
    if (!nullToAbsent || deliveryPlace != null) {
      map['delivery_place'] = Variable<String>(deliveryPlace);
    }
    if (!nullToAbsent || deliveryType != null) {
      map['delivery_type'] = Variable<String>(deliveryType);
    }
    return map;
  }

  BirthRecordsCompanion toCompanion(bool nullToAbsent) {
    return BirthRecordsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      dateOfBirth: Value(dateOfBirth),
      gestationalAgeWeeksAtBirth: Value(gestationalAgeWeeksAtBirth),
      gestationalAgeDaysAtBirth: Value(gestationalAgeDaysAtBirth),
      birthWeightGrams: birthWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(birthWeightGrams),
      sex: Value(sex),
      deliveryPlace: deliveryPlace == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryPlace),
      deliveryType: deliveryType == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveryType),
    );
  }

  factory BirthRecordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BirthRecordRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      dateOfBirth: $BirthRecordsTable.$converterdateOfBirth.fromJson(
        serializer.fromJson<String>(json['dateOfBirth']),
      ),
      gestationalAgeWeeksAtBirth: serializer.fromJson<int>(
        json['gestationalAgeWeeksAtBirth'],
      ),
      gestationalAgeDaysAtBirth: serializer.fromJson<int>(
        json['gestationalAgeDaysAtBirth'],
      ),
      birthWeightGrams: serializer.fromJson<int?>(json['birthWeightGrams']),
      sex: serializer.fromJson<String>(json['sex']),
      deliveryPlace: serializer.fromJson<String?>(json['deliveryPlace']),
      deliveryType: serializer.fromJson<String?>(json['deliveryType']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'dateOfBirth': serializer.toJson<String>(
        $BirthRecordsTable.$converterdateOfBirth.toJson(dateOfBirth),
      ),
      'gestationalAgeWeeksAtBirth': serializer.toJson<int>(
        gestationalAgeWeeksAtBirth,
      ),
      'gestationalAgeDaysAtBirth': serializer.toJson<int>(
        gestationalAgeDaysAtBirth,
      ),
      'birthWeightGrams': serializer.toJson<int?>(birthWeightGrams),
      'sex': serializer.toJson<String>(sex),
      'deliveryPlace': serializer.toJson<String?>(deliveryPlace),
      'deliveryType': serializer.toJson<String?>(deliveryType),
    };
  }

  BirthRecordRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    LocalDate? dateOfBirth,
    int? gestationalAgeWeeksAtBirth,
    int? gestationalAgeDaysAtBirth,
    Value<int?> birthWeightGrams = const Value.absent(),
    String? sex,
    Value<String?> deliveryPlace = const Value.absent(),
    Value<String?> deliveryType = const Value.absent(),
  }) => BirthRecordRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    gestationalAgeWeeksAtBirth:
        gestationalAgeWeeksAtBirth ?? this.gestationalAgeWeeksAtBirth,
    gestationalAgeDaysAtBirth:
        gestationalAgeDaysAtBirth ?? this.gestationalAgeDaysAtBirth,
    birthWeightGrams: birthWeightGrams.present
        ? birthWeightGrams.value
        : this.birthWeightGrams,
    sex: sex ?? this.sex,
    deliveryPlace: deliveryPlace.present
        ? deliveryPlace.value
        : this.deliveryPlace,
    deliveryType: deliveryType.present ? deliveryType.value : this.deliveryType,
  );
  BirthRecordRow copyWithCompanion(BirthRecordsCompanion data) {
    return BirthRecordRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      gestationalAgeWeeksAtBirth: data.gestationalAgeWeeksAtBirth.present
          ? data.gestationalAgeWeeksAtBirth.value
          : this.gestationalAgeWeeksAtBirth,
      gestationalAgeDaysAtBirth: data.gestationalAgeDaysAtBirth.present
          ? data.gestationalAgeDaysAtBirth.value
          : this.gestationalAgeDaysAtBirth,
      birthWeightGrams: data.birthWeightGrams.present
          ? data.birthWeightGrams.value
          : this.birthWeightGrams,
      sex: data.sex.present ? data.sex.value : this.sex,
      deliveryPlace: data.deliveryPlace.present
          ? data.deliveryPlace.value
          : this.deliveryPlace,
      deliveryType: data.deliveryType.present
          ? data.deliveryType.value
          : this.deliveryType,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BirthRecordRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('gestationalAgeWeeksAtBirth: $gestationalAgeWeeksAtBirth, ')
          ..write('gestationalAgeDaysAtBirth: $gestationalAgeDaysAtBirth, ')
          ..write('birthWeightGrams: $birthWeightGrams, ')
          ..write('sex: $sex, ')
          ..write('deliveryPlace: $deliveryPlace, ')
          ..write('deliveryType: $deliveryType')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    dateOfBirth,
    gestationalAgeWeeksAtBirth,
    gestationalAgeDaysAtBirth,
    birthWeightGrams,
    sex,
    deliveryPlace,
    deliveryType,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BirthRecordRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.dateOfBirth == this.dateOfBirth &&
          other.gestationalAgeWeeksAtBirth == this.gestationalAgeWeeksAtBirth &&
          other.gestationalAgeDaysAtBirth == this.gestationalAgeDaysAtBirth &&
          other.birthWeightGrams == this.birthWeightGrams &&
          other.sex == this.sex &&
          other.deliveryPlace == this.deliveryPlace &&
          other.deliveryType == this.deliveryType);
}

class BirthRecordsCompanion extends UpdateCompanion<BirthRecordRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<LocalDate> dateOfBirth;
  final Value<int> gestationalAgeWeeksAtBirth;
  final Value<int> gestationalAgeDaysAtBirth;
  final Value<int?> birthWeightGrams;
  final Value<String> sex;
  final Value<String?> deliveryPlace;
  final Value<String?> deliveryType;
  final Value<int> rowid;
  const BirthRecordsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.gestationalAgeWeeksAtBirth = const Value.absent(),
    this.gestationalAgeDaysAtBirth = const Value.absent(),
    this.birthWeightGrams = const Value.absent(),
    this.sex = const Value.absent(),
    this.deliveryPlace = const Value.absent(),
    this.deliveryType = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BirthRecordsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required LocalDate dateOfBirth,
    required int gestationalAgeWeeksAtBirth,
    required int gestationalAgeDaysAtBirth,
    this.birthWeightGrams = const Value.absent(),
    required String sex,
    this.deliveryPlace = const Value.absent(),
    this.deliveryType = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       dateOfBirth = Value(dateOfBirth),
       gestationalAgeWeeksAtBirth = Value(gestationalAgeWeeksAtBirth),
       gestationalAgeDaysAtBirth = Value(gestationalAgeDaysAtBirth),
       sex = Value(sex);
  static Insertable<BirthRecordRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? dateOfBirth,
    Expression<int>? gestationalAgeWeeksAtBirth,
    Expression<int>? gestationalAgeDaysAtBirth,
    Expression<int>? birthWeightGrams,
    Expression<String>? sex,
    Expression<String>? deliveryPlace,
    Expression<String>? deliveryType,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (gestationalAgeWeeksAtBirth != null)
        'gestational_age_weeks_at_birth': gestationalAgeWeeksAtBirth,
      if (gestationalAgeDaysAtBirth != null)
        'gestational_age_days_at_birth': gestationalAgeDaysAtBirth,
      if (birthWeightGrams != null) 'birth_weight_grams': birthWeightGrams,
      if (sex != null) 'sex': sex,
      if (deliveryPlace != null) 'delivery_place': deliveryPlace,
      if (deliveryType != null) 'delivery_type': deliveryType,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BirthRecordsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<LocalDate>? dateOfBirth,
    Value<int>? gestationalAgeWeeksAtBirth,
    Value<int>? gestationalAgeDaysAtBirth,
    Value<int?>? birthWeightGrams,
    Value<String>? sex,
    Value<String?>? deliveryPlace,
    Value<String?>? deliveryType,
    Value<int>? rowid,
  }) {
    return BirthRecordsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gestationalAgeWeeksAtBirth:
          gestationalAgeWeeksAtBirth ?? this.gestationalAgeWeeksAtBirth,
      gestationalAgeDaysAtBirth:
          gestationalAgeDaysAtBirth ?? this.gestationalAgeDaysAtBirth,
      birthWeightGrams: birthWeightGrams ?? this.birthWeightGrams,
      sex: sex ?? this.sex,
      deliveryPlace: deliveryPlace ?? this.deliveryPlace,
      deliveryType: deliveryType ?? this.deliveryType,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(
        $BirthRecordsTable.$converterdateOfBirth.toSql(dateOfBirth.value),
      );
    }
    if (gestationalAgeWeeksAtBirth.present) {
      map['gestational_age_weeks_at_birth'] = Variable<int>(
        gestationalAgeWeeksAtBirth.value,
      );
    }
    if (gestationalAgeDaysAtBirth.present) {
      map['gestational_age_days_at_birth'] = Variable<int>(
        gestationalAgeDaysAtBirth.value,
      );
    }
    if (birthWeightGrams.present) {
      map['birth_weight_grams'] = Variable<int>(birthWeightGrams.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (deliveryPlace.present) {
      map['delivery_place'] = Variable<String>(deliveryPlace.value);
    }
    if (deliveryType.present) {
      map['delivery_type'] = Variable<String>(deliveryType.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BirthRecordsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('gestationalAgeWeeksAtBirth: $gestationalAgeWeeksAtBirth, ')
          ..write('gestationalAgeDaysAtBirth: $gestationalAgeDaysAtBirth, ')
          ..write('birthWeightGrams: $birthWeightGrams, ')
          ..write('sex: $sex, ')
          ..write('deliveryPlace: $deliveryPlace, ')
          ..write('deliveryType: $deliveryType, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChildrenTable extends Children with TableInfo<$ChildrenTable, ChildRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChildrenTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> dateOfBirth =
      GeneratedColumn<String>(
        'date_of_birth',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($ChildrenTable.$converterdateOfBirth);
  static const VerificationMeta _sexMeta = const VerificationMeta('sex');
  @override
  late final GeneratedColumn<String> sex = GeneratedColumn<String>(
    'sex',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthRecordIdMeta = const VerificationMeta(
    'birthRecordId',
  );
  @override
  late final GeneratedColumn<String> birthRecordId = GeneratedColumn<String>(
    'birth_record_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gestationalAgeDaysAtBirthMeta =
      const VerificationMeta('gestationalAgeDaysAtBirth');
  @override
  late final GeneratedColumn<int> gestationalAgeDaysAtBirth =
      GeneratedColumn<int>(
        'gestational_age_days_at_birth',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _jeOfferedMeta = const VerificationMeta(
    'jeOffered',
  );
  @override
  late final GeneratedColumn<bool> jeOffered = GeneratedColumn<bool>(
    'je_offered',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("je_offered" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    name,
    dateOfBirth,
    sex,
    birthRecordId,
    gestationalAgeDaysAtBirth,
    jeOffered,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'children';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChildRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sex')) {
      context.handle(
        _sexMeta,
        sex.isAcceptableOrUnknown(data['sex']!, _sexMeta),
      );
    } else if (isInserting) {
      context.missing(_sexMeta);
    }
    if (data.containsKey('birth_record_id')) {
      context.handle(
        _birthRecordIdMeta,
        birthRecordId.isAcceptableOrUnknown(
          data['birth_record_id']!,
          _birthRecordIdMeta,
        ),
      );
    }
    if (data.containsKey('gestational_age_days_at_birth')) {
      context.handle(
        _gestationalAgeDaysAtBirthMeta,
        gestationalAgeDaysAtBirth.isAcceptableOrUnknown(
          data['gestational_age_days_at_birth']!,
          _gestationalAgeDaysAtBirthMeta,
        ),
      );
    }
    if (data.containsKey('je_offered')) {
      context.handle(
        _jeOfferedMeta,
        jeOffered.isAcceptableOrUnknown(data['je_offered']!, _jeOfferedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChildRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChildRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dateOfBirth: $ChildrenTable.$converterdateOfBirth.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date_of_birth'],
        )!,
      ),
      sex: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sex'],
      )!,
      birthRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}birth_record_id'],
      ),
      gestationalAgeDaysAtBirth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gestational_age_days_at_birth'],
      ),
      jeOffered: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}je_offered'],
      )!,
    );
  }

  @override
  $ChildrenTable createAlias(String alias) {
    return $ChildrenTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $converterdateOfBirth =
      const LocalDateConverter();
}

class ChildRow extends DataClass implements Insertable<ChildRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String name;
  final LocalDate dateOfBirth;
  final String sex;
  final String? birthRecordId;

  /// Gestational age at birth in days (for corrected age); null = term/unknown.
  final int? gestationalAgeDaysAtBirth;

  /// JE vaccine offered in the family's district (TODO(clinical): endemic list).
  final bool jeOffered;
  const ChildRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.name,
    required this.dateOfBirth,
    required this.sex,
    this.birthRecordId,
    this.gestationalAgeDaysAtBirth,
    required this.jeOffered,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['name'] = Variable<String>(name);
    {
      map['date_of_birth'] = Variable<String>(
        $ChildrenTable.$converterdateOfBirth.toSql(dateOfBirth),
      );
    }
    map['sex'] = Variable<String>(sex);
    if (!nullToAbsent || birthRecordId != null) {
      map['birth_record_id'] = Variable<String>(birthRecordId);
    }
    if (!nullToAbsent || gestationalAgeDaysAtBirth != null) {
      map['gestational_age_days_at_birth'] = Variable<int>(
        gestationalAgeDaysAtBirth,
      );
    }
    map['je_offered'] = Variable<bool>(jeOffered);
    return map;
  }

  ChildrenCompanion toCompanion(bool nullToAbsent) {
    return ChildrenCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      name: Value(name),
      dateOfBirth: Value(dateOfBirth),
      sex: Value(sex),
      birthRecordId: birthRecordId == null && nullToAbsent
          ? const Value.absent()
          : Value(birthRecordId),
      gestationalAgeDaysAtBirth:
          gestationalAgeDaysAtBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(gestationalAgeDaysAtBirth),
      jeOffered: Value(jeOffered),
    );
  }

  factory ChildRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChildRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      name: serializer.fromJson<String>(json['name']),
      dateOfBirth: $ChildrenTable.$converterdateOfBirth.fromJson(
        serializer.fromJson<String>(json['dateOfBirth']),
      ),
      sex: serializer.fromJson<String>(json['sex']),
      birthRecordId: serializer.fromJson<String?>(json['birthRecordId']),
      gestationalAgeDaysAtBirth: serializer.fromJson<int?>(
        json['gestationalAgeDaysAtBirth'],
      ),
      jeOffered: serializer.fromJson<bool>(json['jeOffered']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'name': serializer.toJson<String>(name),
      'dateOfBirth': serializer.toJson<String>(
        $ChildrenTable.$converterdateOfBirth.toJson(dateOfBirth),
      ),
      'sex': serializer.toJson<String>(sex),
      'birthRecordId': serializer.toJson<String?>(birthRecordId),
      'gestationalAgeDaysAtBirth': serializer.toJson<int?>(
        gestationalAgeDaysAtBirth,
      ),
      'jeOffered': serializer.toJson<bool>(jeOffered),
    };
  }

  ChildRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? name,
    LocalDate? dateOfBirth,
    String? sex,
    Value<String?> birthRecordId = const Value.absent(),
    Value<int?> gestationalAgeDaysAtBirth = const Value.absent(),
    bool? jeOffered,
  }) => ChildRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    name: name ?? this.name,
    dateOfBirth: dateOfBirth ?? this.dateOfBirth,
    sex: sex ?? this.sex,
    birthRecordId: birthRecordId.present
        ? birthRecordId.value
        : this.birthRecordId,
    gestationalAgeDaysAtBirth: gestationalAgeDaysAtBirth.present
        ? gestationalAgeDaysAtBirth.value
        : this.gestationalAgeDaysAtBirth,
    jeOffered: jeOffered ?? this.jeOffered,
  );
  ChildRow copyWithCompanion(ChildrenCompanion data) {
    return ChildRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      name: data.name.present ? data.name.value : this.name,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      sex: data.sex.present ? data.sex.value : this.sex,
      birthRecordId: data.birthRecordId.present
          ? data.birthRecordId.value
          : this.birthRecordId,
      gestationalAgeDaysAtBirth: data.gestationalAgeDaysAtBirth.present
          ? data.gestationalAgeDaysAtBirth.value
          : this.gestationalAgeDaysAtBirth,
      jeOffered: data.jeOffered.present ? data.jeOffered.value : this.jeOffered,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChildRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('sex: $sex, ')
          ..write('birthRecordId: $birthRecordId, ')
          ..write('gestationalAgeDaysAtBirth: $gestationalAgeDaysAtBirth, ')
          ..write('jeOffered: $jeOffered')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    name,
    dateOfBirth,
    sex,
    birthRecordId,
    gestationalAgeDaysAtBirth,
    jeOffered,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChildRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.name == this.name &&
          other.dateOfBirth == this.dateOfBirth &&
          other.sex == this.sex &&
          other.birthRecordId == this.birthRecordId &&
          other.gestationalAgeDaysAtBirth == this.gestationalAgeDaysAtBirth &&
          other.jeOffered == this.jeOffered);
}

class ChildrenCompanion extends UpdateCompanion<ChildRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> name;
  final Value<LocalDate> dateOfBirth;
  final Value<String> sex;
  final Value<String?> birthRecordId;
  final Value<int?> gestationalAgeDaysAtBirth;
  final Value<bool> jeOffered;
  final Value<int> rowid;
  const ChildrenCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.sex = const Value.absent(),
    this.birthRecordId = const Value.absent(),
    this.gestationalAgeDaysAtBirth = const Value.absent(),
    this.jeOffered = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChildrenCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String name,
    required LocalDate dateOfBirth,
    required String sex,
    this.birthRecordId = const Value.absent(),
    this.gestationalAgeDaysAtBirth = const Value.absent(),
    this.jeOffered = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       dateOfBirth = Value(dateOfBirth),
       sex = Value(sex);
  static Insertable<ChildRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? name,
    Expression<String>? dateOfBirth,
    Expression<String>? sex,
    Expression<String>? birthRecordId,
    Expression<int>? gestationalAgeDaysAtBirth,
    Expression<bool>? jeOffered,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (name != null) 'name': name,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (sex != null) 'sex': sex,
      if (birthRecordId != null) 'birth_record_id': birthRecordId,
      if (gestationalAgeDaysAtBirth != null)
        'gestational_age_days_at_birth': gestationalAgeDaysAtBirth,
      if (jeOffered != null) 'je_offered': jeOffered,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChildrenCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? name,
    Value<LocalDate>? dateOfBirth,
    Value<String>? sex,
    Value<String?>? birthRecordId,
    Value<int?>? gestationalAgeDaysAtBirth,
    Value<bool>? jeOffered,
    Value<int>? rowid,
  }) {
    return ChildrenCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      sex: sex ?? this.sex,
      birthRecordId: birthRecordId ?? this.birthRecordId,
      gestationalAgeDaysAtBirth:
          gestationalAgeDaysAtBirth ?? this.gestationalAgeDaysAtBirth,
      jeOffered: jeOffered ?? this.jeOffered,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(
        $ChildrenTable.$converterdateOfBirth.toSql(dateOfBirth.value),
      );
    }
    if (sex.present) {
      map['sex'] = Variable<String>(sex.value);
    }
    if (birthRecordId.present) {
      map['birth_record_id'] = Variable<String>(birthRecordId.value);
    }
    if (gestationalAgeDaysAtBirth.present) {
      map['gestational_age_days_at_birth'] = Variable<int>(
        gestationalAgeDaysAtBirth.value,
      );
    }
    if (jeOffered.present) {
      map['je_offered'] = Variable<bool>(jeOffered.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChildrenCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('sex: $sex, ')
          ..write('birthRecordId: $birthRecordId, ')
          ..write('gestationalAgeDaysAtBirth: $gestationalAgeDaysAtBirth, ')
          ..write('jeOffered: $jeOffered, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ImmunisationDosesTable extends ImmunisationDoses
    with TableInfo<$ImmunisationDosesTable, ImmunisationDoseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ImmunisationDosesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pregnancyIdMeta = const VerificationMeta(
    'pregnancyId',
  );
  @override
  late final GeneratedColumn<String> pregnancyId = GeneratedColumn<String>(
    'pregnancy_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vaccineCodeMeta = const VerificationMeta(
    'vaccineCode',
  );
  @override
  late final GeneratedColumn<String> vaccineCode = GeneratedColumn<String>(
    'vaccine_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseNumberMeta = const VerificationMeta(
    'doseNumber',
  );
  @override
  late final GeneratedColumn<int> doseNumber = GeneratedColumn<int>(
    'dose_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate?, String> givenDate =
      GeneratedColumn<String>(
        'given_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<LocalDate?>($ImmunisationDosesTable.$convertergivenDaten);
  static const VerificationMeta _batchNoMeta = const VerificationMeta(
    'batchNo',
  );
  @override
  late final GeneratedColumn<String> batchNo = GeneratedColumn<String>(
    'batch_no',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _placeMeta = const VerificationMeta('place');
  @override
  late final GeneratedColumn<String> place = GeneratedColumn<String>(
    'place',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedFromCardMeta = const VerificationMeta(
    'recordedFromCard',
  );
  @override
  late final GeneratedColumn<bool> recordedFromCard = GeneratedColumn<bool>(
    'recorded_from_card',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("recorded_from_card" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    pregnancyId,
    vaccineCode,
    doseNumber,
    givenDate,
    batchNo,
    place,
    recordedFromCard,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'immunisation_doses';
  @override
  VerificationContext validateIntegrity(
    Insertable<ImmunisationDoseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    }
    if (data.containsKey('pregnancy_id')) {
      context.handle(
        _pregnancyIdMeta,
        pregnancyId.isAcceptableOrUnknown(
          data['pregnancy_id']!,
          _pregnancyIdMeta,
        ),
      );
    }
    if (data.containsKey('vaccine_code')) {
      context.handle(
        _vaccineCodeMeta,
        vaccineCode.isAcceptableOrUnknown(
          data['vaccine_code']!,
          _vaccineCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_vaccineCodeMeta);
    }
    if (data.containsKey('dose_number')) {
      context.handle(
        _doseNumberMeta,
        doseNumber.isAcceptableOrUnknown(data['dose_number']!, _doseNumberMeta),
      );
    }
    if (data.containsKey('batch_no')) {
      context.handle(
        _batchNoMeta,
        batchNo.isAcceptableOrUnknown(data['batch_no']!, _batchNoMeta),
      );
    }
    if (data.containsKey('place')) {
      context.handle(
        _placeMeta,
        place.isAcceptableOrUnknown(data['place']!, _placeMeta),
      );
    }
    if (data.containsKey('recorded_from_card')) {
      context.handle(
        _recordedFromCardMeta,
        recordedFromCard.isAcceptableOrUnknown(
          data['recorded_from_card']!,
          _recordedFromCardMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ImmunisationDoseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ImmunisationDoseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      ),
      pregnancyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pregnancy_id'],
      ),
      vaccineCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vaccine_code'],
      )!,
      doseNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dose_number'],
      )!,
      givenDate: $ImmunisationDosesTable.$convertergivenDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}given_date'],
        ),
      ),
      batchNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_no'],
      ),
      place: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}place'],
      ),
      recordedFromCard: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}recorded_from_card'],
      )!,
    );
  }

  @override
  $ImmunisationDosesTable createAlias(String alias) {
    return $ImmunisationDosesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $convertergivenDate =
      const LocalDateConverter();
  static JsonTypeConverter2<LocalDate?, String?, String?> $convertergivenDaten =
      JsonTypeConverter2.asNullable($convertergivenDate);
}

class ImmunisationDoseRow extends DataClass
    implements Insertable<ImmunisationDoseRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String? childId;
  final String? pregnancyId;
  final String vaccineCode;
  final int doseNumber;
  final LocalDate? givenDate;
  final String? batchNo;
  final String? place;
  final bool recordedFromCard;
  const ImmunisationDoseRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    this.childId,
    this.pregnancyId,
    required this.vaccineCode,
    required this.doseNumber,
    this.givenDate,
    this.batchNo,
    this.place,
    required this.recordedFromCard,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || childId != null) {
      map['child_id'] = Variable<String>(childId);
    }
    if (!nullToAbsent || pregnancyId != null) {
      map['pregnancy_id'] = Variable<String>(pregnancyId);
    }
    map['vaccine_code'] = Variable<String>(vaccineCode);
    map['dose_number'] = Variable<int>(doseNumber);
    if (!nullToAbsent || givenDate != null) {
      map['given_date'] = Variable<String>(
        $ImmunisationDosesTable.$convertergivenDaten.toSql(givenDate),
      );
    }
    if (!nullToAbsent || batchNo != null) {
      map['batch_no'] = Variable<String>(batchNo);
    }
    if (!nullToAbsent || place != null) {
      map['place'] = Variable<String>(place);
    }
    map['recorded_from_card'] = Variable<bool>(recordedFromCard);
    return map;
  }

  ImmunisationDosesCompanion toCompanion(bool nullToAbsent) {
    return ImmunisationDosesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      childId: childId == null && nullToAbsent
          ? const Value.absent()
          : Value(childId),
      pregnancyId: pregnancyId == null && nullToAbsent
          ? const Value.absent()
          : Value(pregnancyId),
      vaccineCode: Value(vaccineCode),
      doseNumber: Value(doseNumber),
      givenDate: givenDate == null && nullToAbsent
          ? const Value.absent()
          : Value(givenDate),
      batchNo: batchNo == null && nullToAbsent
          ? const Value.absent()
          : Value(batchNo),
      place: place == null && nullToAbsent
          ? const Value.absent()
          : Value(place),
      recordedFromCard: Value(recordedFromCard),
    );
  }

  factory ImmunisationDoseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ImmunisationDoseRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      childId: serializer.fromJson<String?>(json['childId']),
      pregnancyId: serializer.fromJson<String?>(json['pregnancyId']),
      vaccineCode: serializer.fromJson<String>(json['vaccineCode']),
      doseNumber: serializer.fromJson<int>(json['doseNumber']),
      givenDate: $ImmunisationDosesTable.$convertergivenDaten.fromJson(
        serializer.fromJson<String?>(json['givenDate']),
      ),
      batchNo: serializer.fromJson<String?>(json['batchNo']),
      place: serializer.fromJson<String?>(json['place']),
      recordedFromCard: serializer.fromJson<bool>(json['recordedFromCard']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'childId': serializer.toJson<String?>(childId),
      'pregnancyId': serializer.toJson<String?>(pregnancyId),
      'vaccineCode': serializer.toJson<String>(vaccineCode),
      'doseNumber': serializer.toJson<int>(doseNumber),
      'givenDate': serializer.toJson<String?>(
        $ImmunisationDosesTable.$convertergivenDaten.toJson(givenDate),
      ),
      'batchNo': serializer.toJson<String?>(batchNo),
      'place': serializer.toJson<String?>(place),
      'recordedFromCard': serializer.toJson<bool>(recordedFromCard),
    };
  }

  ImmunisationDoseRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    Value<String?> childId = const Value.absent(),
    Value<String?> pregnancyId = const Value.absent(),
    String? vaccineCode,
    int? doseNumber,
    Value<LocalDate?> givenDate = const Value.absent(),
    Value<String?> batchNo = const Value.absent(),
    Value<String?> place = const Value.absent(),
    bool? recordedFromCard,
  }) => ImmunisationDoseRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    childId: childId.present ? childId.value : this.childId,
    pregnancyId: pregnancyId.present ? pregnancyId.value : this.pregnancyId,
    vaccineCode: vaccineCode ?? this.vaccineCode,
    doseNumber: doseNumber ?? this.doseNumber,
    givenDate: givenDate.present ? givenDate.value : this.givenDate,
    batchNo: batchNo.present ? batchNo.value : this.batchNo,
    place: place.present ? place.value : this.place,
    recordedFromCard: recordedFromCard ?? this.recordedFromCard,
  );
  ImmunisationDoseRow copyWithCompanion(ImmunisationDosesCompanion data) {
    return ImmunisationDoseRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      childId: data.childId.present ? data.childId.value : this.childId,
      pregnancyId: data.pregnancyId.present
          ? data.pregnancyId.value
          : this.pregnancyId,
      vaccineCode: data.vaccineCode.present
          ? data.vaccineCode.value
          : this.vaccineCode,
      doseNumber: data.doseNumber.present
          ? data.doseNumber.value
          : this.doseNumber,
      givenDate: data.givenDate.present ? data.givenDate.value : this.givenDate,
      batchNo: data.batchNo.present ? data.batchNo.value : this.batchNo,
      place: data.place.present ? data.place.value : this.place,
      recordedFromCard: data.recordedFromCard.present
          ? data.recordedFromCard.value
          : this.recordedFromCard,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ImmunisationDoseRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('pregnancyId: $pregnancyId, ')
          ..write('vaccineCode: $vaccineCode, ')
          ..write('doseNumber: $doseNumber, ')
          ..write('givenDate: $givenDate, ')
          ..write('batchNo: $batchNo, ')
          ..write('place: $place, ')
          ..write('recordedFromCard: $recordedFromCard')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    pregnancyId,
    vaccineCode,
    doseNumber,
    givenDate,
    batchNo,
    place,
    recordedFromCard,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ImmunisationDoseRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.childId == this.childId &&
          other.pregnancyId == this.pregnancyId &&
          other.vaccineCode == this.vaccineCode &&
          other.doseNumber == this.doseNumber &&
          other.givenDate == this.givenDate &&
          other.batchNo == this.batchNo &&
          other.place == this.place &&
          other.recordedFromCard == this.recordedFromCard);
}

class ImmunisationDosesCompanion extends UpdateCompanion<ImmunisationDoseRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String?> childId;
  final Value<String?> pregnancyId;
  final Value<String> vaccineCode;
  final Value<int> doseNumber;
  final Value<LocalDate?> givenDate;
  final Value<String?> batchNo;
  final Value<String?> place;
  final Value<bool> recordedFromCard;
  final Value<int> rowid;
  const ImmunisationDosesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.childId = const Value.absent(),
    this.pregnancyId = const Value.absent(),
    this.vaccineCode = const Value.absent(),
    this.doseNumber = const Value.absent(),
    this.givenDate = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.place = const Value.absent(),
    this.recordedFromCard = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ImmunisationDosesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.childId = const Value.absent(),
    this.pregnancyId = const Value.absent(),
    required String vaccineCode,
    this.doseNumber = const Value.absent(),
    this.givenDate = const Value.absent(),
    this.batchNo = const Value.absent(),
    this.place = const Value.absent(),
    this.recordedFromCard = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       vaccineCode = Value(vaccineCode);
  static Insertable<ImmunisationDoseRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? childId,
    Expression<String>? pregnancyId,
    Expression<String>? vaccineCode,
    Expression<int>? doseNumber,
    Expression<String>? givenDate,
    Expression<String>? batchNo,
    Expression<String>? place,
    Expression<bool>? recordedFromCard,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (childId != null) 'child_id': childId,
      if (pregnancyId != null) 'pregnancy_id': pregnancyId,
      if (vaccineCode != null) 'vaccine_code': vaccineCode,
      if (doseNumber != null) 'dose_number': doseNumber,
      if (givenDate != null) 'given_date': givenDate,
      if (batchNo != null) 'batch_no': batchNo,
      if (place != null) 'place': place,
      if (recordedFromCard != null) 'recorded_from_card': recordedFromCard,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ImmunisationDosesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String?>? childId,
    Value<String?>? pregnancyId,
    Value<String>? vaccineCode,
    Value<int>? doseNumber,
    Value<LocalDate?>? givenDate,
    Value<String?>? batchNo,
    Value<String?>? place,
    Value<bool>? recordedFromCard,
    Value<int>? rowid,
  }) {
    return ImmunisationDosesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      childId: childId ?? this.childId,
      pregnancyId: pregnancyId ?? this.pregnancyId,
      vaccineCode: vaccineCode ?? this.vaccineCode,
      doseNumber: doseNumber ?? this.doseNumber,
      givenDate: givenDate ?? this.givenDate,
      batchNo: batchNo ?? this.batchNo,
      place: place ?? this.place,
      recordedFromCard: recordedFromCard ?? this.recordedFromCard,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (pregnancyId.present) {
      map['pregnancy_id'] = Variable<String>(pregnancyId.value);
    }
    if (vaccineCode.present) {
      map['vaccine_code'] = Variable<String>(vaccineCode.value);
    }
    if (doseNumber.present) {
      map['dose_number'] = Variable<int>(doseNumber.value);
    }
    if (givenDate.present) {
      map['given_date'] = Variable<String>(
        $ImmunisationDosesTable.$convertergivenDaten.toSql(givenDate.value),
      );
    }
    if (batchNo.present) {
      map['batch_no'] = Variable<String>(batchNo.value);
    }
    if (place.present) {
      map['place'] = Variable<String>(place.value);
    }
    if (recordedFromCard.present) {
      map['recorded_from_card'] = Variable<bool>(recordedFromCard.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ImmunisationDosesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('pregnancyId: $pregnancyId, ')
          ..write('vaccineCode: $vaccineCode, ')
          ..write('doseNumber: $doseNumber, ')
          ..write('givenDate: $givenDate, ')
          ..write('batchNo: $batchNo, ')
          ..write('place: $place, ')
          ..write('recordedFromCard: $recordedFromCard, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GrowthMeasurementsTable extends GrowthMeasurements
    with TableInfo<$GrowthMeasurementsTable, GrowthMeasurementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrowthMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> measuredOn =
      GeneratedColumn<String>(
        'measured_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>($GrowthMeasurementsTable.$convertermeasuredOn);
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lengthHeightCmMeta = const VerificationMeta(
    'lengthHeightCm',
  );
  @override
  late final GeneratedColumn<double> lengthHeightCm = GeneratedColumn<double>(
    'length_height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headCircumferenceCmMeta =
      const VerificationMeta('headCircumferenceCm');
  @override
  late final GeneratedColumn<double> headCircumferenceCm =
      GeneratedColumn<double>(
        'head_circumference_cm',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    measuredOn,
    weightKg,
    lengthHeightCm,
    headCircumferenceCm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'growth_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrowthMeasurementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('length_height_cm')) {
      context.handle(
        _lengthHeightCmMeta,
        lengthHeightCm.isAcceptableOrUnknown(
          data['length_height_cm']!,
          _lengthHeightCmMeta,
        ),
      );
    }
    if (data.containsKey('head_circumference_cm')) {
      context.handle(
        _headCircumferenceCmMeta,
        headCircumferenceCm.isAcceptableOrUnknown(
          data['head_circumference_cm']!,
          _headCircumferenceCmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrowthMeasurementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrowthMeasurementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      measuredOn: $GrowthMeasurementsTable.$convertermeasuredOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}measured_on'],
        )!,
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      lengthHeightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}length_height_cm'],
      ),
      headCircumferenceCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}head_circumference_cm'],
      ),
    );
  }

  @override
  $GrowthMeasurementsTable createAlias(String alias) {
    return $GrowthMeasurementsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $convertermeasuredOn =
      const LocalDateConverter();
}

class GrowthMeasurementRow extends DataClass
    implements Insertable<GrowthMeasurementRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String childId;
  final LocalDate measuredOn;
  final double? weightKg;
  final double? lengthHeightCm;
  final double? headCircumferenceCm;
  const GrowthMeasurementRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.childId,
    required this.measuredOn,
    this.weightKg,
    this.lengthHeightCm,
    this.headCircumferenceCm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['child_id'] = Variable<String>(childId);
    {
      map['measured_on'] = Variable<String>(
        $GrowthMeasurementsTable.$convertermeasuredOn.toSql(measuredOn),
      );
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || lengthHeightCm != null) {
      map['length_height_cm'] = Variable<double>(lengthHeightCm);
    }
    if (!nullToAbsent || headCircumferenceCm != null) {
      map['head_circumference_cm'] = Variable<double>(headCircumferenceCm);
    }
    return map;
  }

  GrowthMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return GrowthMeasurementsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      childId: Value(childId),
      measuredOn: Value(measuredOn),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      lengthHeightCm: lengthHeightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(lengthHeightCm),
      headCircumferenceCm: headCircumferenceCm == null && nullToAbsent
          ? const Value.absent()
          : Value(headCircumferenceCm),
    );
  }

  factory GrowthMeasurementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrowthMeasurementRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      childId: serializer.fromJson<String>(json['childId']),
      measuredOn: $GrowthMeasurementsTable.$convertermeasuredOn.fromJson(
        serializer.fromJson<String>(json['measuredOn']),
      ),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      lengthHeightCm: serializer.fromJson<double?>(json['lengthHeightCm']),
      headCircumferenceCm: serializer.fromJson<double?>(
        json['headCircumferenceCm'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'childId': serializer.toJson<String>(childId),
      'measuredOn': serializer.toJson<String>(
        $GrowthMeasurementsTable.$convertermeasuredOn.toJson(measuredOn),
      ),
      'weightKg': serializer.toJson<double?>(weightKg),
      'lengthHeightCm': serializer.toJson<double?>(lengthHeightCm),
      'headCircumferenceCm': serializer.toJson<double?>(headCircumferenceCm),
    };
  }

  GrowthMeasurementRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? childId,
    LocalDate? measuredOn,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> lengthHeightCm = const Value.absent(),
    Value<double?> headCircumferenceCm = const Value.absent(),
  }) => GrowthMeasurementRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    childId: childId ?? this.childId,
    measuredOn: measuredOn ?? this.measuredOn,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    lengthHeightCm: lengthHeightCm.present
        ? lengthHeightCm.value
        : this.lengthHeightCm,
    headCircumferenceCm: headCircumferenceCm.present
        ? headCircumferenceCm.value
        : this.headCircumferenceCm,
  );
  GrowthMeasurementRow copyWithCompanion(GrowthMeasurementsCompanion data) {
    return GrowthMeasurementRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      childId: data.childId.present ? data.childId.value : this.childId,
      measuredOn: data.measuredOn.present
          ? data.measuredOn.value
          : this.measuredOn,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      lengthHeightCm: data.lengthHeightCm.present
          ? data.lengthHeightCm.value
          : this.lengthHeightCm,
      headCircumferenceCm: data.headCircumferenceCm.present
          ? data.headCircumferenceCm.value
          : this.headCircumferenceCm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrowthMeasurementRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('measuredOn: $measuredOn, ')
          ..write('weightKg: $weightKg, ')
          ..write('lengthHeightCm: $lengthHeightCm, ')
          ..write('headCircumferenceCm: $headCircumferenceCm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    measuredOn,
    weightKg,
    lengthHeightCm,
    headCircumferenceCm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrowthMeasurementRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.childId == this.childId &&
          other.measuredOn == this.measuredOn &&
          other.weightKg == this.weightKg &&
          other.lengthHeightCm == this.lengthHeightCm &&
          other.headCircumferenceCm == this.headCircumferenceCm);
}

class GrowthMeasurementsCompanion
    extends UpdateCompanion<GrowthMeasurementRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> childId;
  final Value<LocalDate> measuredOn;
  final Value<double?> weightKg;
  final Value<double?> lengthHeightCm;
  final Value<double?> headCircumferenceCm;
  final Value<int> rowid;
  const GrowthMeasurementsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.childId = const Value.absent(),
    this.measuredOn = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.lengthHeightCm = const Value.absent(),
    this.headCircumferenceCm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GrowthMeasurementsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String childId,
    required LocalDate measuredOn,
    this.weightKg = const Value.absent(),
    this.lengthHeightCm = const Value.absent(),
    this.headCircumferenceCm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       childId = Value(childId),
       measuredOn = Value(measuredOn);
  static Insertable<GrowthMeasurementRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? childId,
    Expression<String>? measuredOn,
    Expression<double>? weightKg,
    Expression<double>? lengthHeightCm,
    Expression<double>? headCircumferenceCm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (childId != null) 'child_id': childId,
      if (measuredOn != null) 'measured_on': measuredOn,
      if (weightKg != null) 'weight_kg': weightKg,
      if (lengthHeightCm != null) 'length_height_cm': lengthHeightCm,
      if (headCircumferenceCm != null)
        'head_circumference_cm': headCircumferenceCm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GrowthMeasurementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? childId,
    Value<LocalDate>? measuredOn,
    Value<double?>? weightKg,
    Value<double?>? lengthHeightCm,
    Value<double?>? headCircumferenceCm,
    Value<int>? rowid,
  }) {
    return GrowthMeasurementsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      childId: childId ?? this.childId,
      measuredOn: measuredOn ?? this.measuredOn,
      weightKg: weightKg ?? this.weightKg,
      lengthHeightCm: lengthHeightCm ?? this.lengthHeightCm,
      headCircumferenceCm: headCircumferenceCm ?? this.headCircumferenceCm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (measuredOn.present) {
      map['measured_on'] = Variable<String>(
        $GrowthMeasurementsTable.$convertermeasuredOn.toSql(measuredOn.value),
      );
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (lengthHeightCm.present) {
      map['length_height_cm'] = Variable<double>(lengthHeightCm.value);
    }
    if (headCircumferenceCm.present) {
      map['head_circumference_cm'] = Variable<double>(
        headCircumferenceCm.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrowthMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('measuredOn: $measuredOn, ')
          ..write('weightKg: $weightKg, ')
          ..write('lengthHeightCm: $lengthHeightCm, ')
          ..write('headCircumferenceCm: $headCircumferenceCm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MilestoneObservationsTable extends MilestoneObservations
    with TableInfo<$MilestoneObservationsTable, MilestoneObservationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MilestoneObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _childIdMeta = const VerificationMeta(
    'childId',
  );
  @override
  late final GeneratedColumn<String> childId = GeneratedColumn<String>(
    'child_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milestoneCodeMeta = const VerificationMeta(
    'milestoneCode',
  );
  @override
  late final GeneratedColumn<String> milestoneCode = GeneratedColumn<String>(
    'milestone_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LocalDate, String> observedOn =
      GeneratedColumn<String>(
        'observed_on',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LocalDate>(
        $MilestoneObservationsTable.$converterobservedOn,
      );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    milestoneCode,
    observedOn,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'milestone_observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<MilestoneObservationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('child_id')) {
      context.handle(
        _childIdMeta,
        childId.isAcceptableOrUnknown(data['child_id']!, _childIdMeta),
      );
    } else if (isInserting) {
      context.missing(_childIdMeta);
    }
    if (data.containsKey('milestone_code')) {
      context.handle(
        _milestoneCodeMeta,
        milestoneCode.isAcceptableOrUnknown(
          data['milestone_code']!,
          _milestoneCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_milestoneCodeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MilestoneObservationRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MilestoneObservationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      childId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}child_id'],
      )!,
      milestoneCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}milestone_code'],
      )!,
      observedOn: $MilestoneObservationsTable.$converterobservedOn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}observed_on'],
        )!,
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $MilestoneObservationsTable createAlias(String alias) {
    return $MilestoneObservationsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<LocalDate, String, String> $converterobservedOn =
      const LocalDateConverter();
}

class MilestoneObservationRow extends DataClass
    implements Insertable<MilestoneObservationRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String childId;
  final String milestoneCode;
  final LocalDate observedOn;

  /// yes | not_yet | unsure
  final String status;
  const MilestoneObservationRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.childId,
    required this.milestoneCode,
    required this.observedOn,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['child_id'] = Variable<String>(childId);
    map['milestone_code'] = Variable<String>(milestoneCode);
    {
      map['observed_on'] = Variable<String>(
        $MilestoneObservationsTable.$converterobservedOn.toSql(observedOn),
      );
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  MilestoneObservationsCompanion toCompanion(bool nullToAbsent) {
    return MilestoneObservationsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      childId: Value(childId),
      milestoneCode: Value(milestoneCode),
      observedOn: Value(observedOn),
      status: Value(status),
    );
  }

  factory MilestoneObservationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MilestoneObservationRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      childId: serializer.fromJson<String>(json['childId']),
      milestoneCode: serializer.fromJson<String>(json['milestoneCode']),
      observedOn: $MilestoneObservationsTable.$converterobservedOn.fromJson(
        serializer.fromJson<String>(json['observedOn']),
      ),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'childId': serializer.toJson<String>(childId),
      'milestoneCode': serializer.toJson<String>(milestoneCode),
      'observedOn': serializer.toJson<String>(
        $MilestoneObservationsTable.$converterobservedOn.toJson(observedOn),
      ),
      'status': serializer.toJson<String>(status),
    };
  }

  MilestoneObservationRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? childId,
    String? milestoneCode,
    LocalDate? observedOn,
    String? status,
  }) => MilestoneObservationRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    childId: childId ?? this.childId,
    milestoneCode: milestoneCode ?? this.milestoneCode,
    observedOn: observedOn ?? this.observedOn,
    status: status ?? this.status,
  );
  MilestoneObservationRow copyWithCompanion(
    MilestoneObservationsCompanion data,
  ) {
    return MilestoneObservationRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      childId: data.childId.present ? data.childId.value : this.childId,
      milestoneCode: data.milestoneCode.present
          ? data.milestoneCode.value
          : this.milestoneCode,
      observedOn: data.observedOn.present
          ? data.observedOn.value
          : this.observedOn,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneObservationRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('milestoneCode: $milestoneCode, ')
          ..write('observedOn: $observedOn, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    childId,
    milestoneCode,
    observedOn,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MilestoneObservationRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.childId == this.childId &&
          other.milestoneCode == this.milestoneCode &&
          other.observedOn == this.observedOn &&
          other.status == this.status);
}

class MilestoneObservationsCompanion
    extends UpdateCompanion<MilestoneObservationRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> childId;
  final Value<String> milestoneCode;
  final Value<LocalDate> observedOn;
  final Value<String> status;
  final Value<int> rowid;
  const MilestoneObservationsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.childId = const Value.absent(),
    this.milestoneCode = const Value.absent(),
    this.observedOn = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MilestoneObservationsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String childId,
    required String milestoneCode,
    required LocalDate observedOn,
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       childId = Value(childId),
       milestoneCode = Value(milestoneCode),
       observedOn = Value(observedOn),
       status = Value(status);
  static Insertable<MilestoneObservationRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? childId,
    Expression<String>? milestoneCode,
    Expression<String>? observedOn,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (childId != null) 'child_id': childId,
      if (milestoneCode != null) 'milestone_code': milestoneCode,
      if (observedOn != null) 'observed_on': observedOn,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MilestoneObservationsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? childId,
    Value<String>? milestoneCode,
    Value<LocalDate>? observedOn,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return MilestoneObservationsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      childId: childId ?? this.childId,
      milestoneCode: milestoneCode ?? this.milestoneCode,
      observedOn: observedOn ?? this.observedOn,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (childId.present) {
      map['child_id'] = Variable<String>(childId.value);
    }
    if (milestoneCode.present) {
      map['milestone_code'] = Variable<String>(milestoneCode.value);
    }
    if (observedOn.present) {
      map['observed_on'] = Variable<String>(
        $MilestoneObservationsTable.$converterobservedOn.toSql(
          observedOn.value,
        ),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MilestoneObservationsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('childId: $childId, ')
          ..write('milestoneCode: $milestoneCode, ')
          ..write('observedOn: $observedOn, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EmergencyContactsTable extends EmergencyContacts
    with TableInfo<$EmergencyContactsTable, EmergencyContactRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmergencyContactsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    label,
    phone,
    isPrimary,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'emergency_contacts';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmergencyContactRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    } else if (isInserting) {
      context.missing(_phoneMeta);
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EmergencyContactRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmergencyContactRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
    );
  }

  @override
  $EmergencyContactsTable createAlias(String alias) {
    return $EmergencyContactsTable(attachedDatabase, alias);
  }
}

class EmergencyContactRow extends DataClass
    implements Insertable<EmergencyContactRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String label;
  final String phone;
  final bool isPrimary;
  const EmergencyContactRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.label,
    required this.phone,
    required this.isPrimary,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['label'] = Variable<String>(label);
    map['phone'] = Variable<String>(phone);
    map['is_primary'] = Variable<bool>(isPrimary);
    return map;
  }

  EmergencyContactsCompanion toCompanion(bool nullToAbsent) {
    return EmergencyContactsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      label: Value(label),
      phone: Value(phone),
      isPrimary: Value(isPrimary),
    );
  }

  factory EmergencyContactRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmergencyContactRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      label: serializer.fromJson<String>(json['label']),
      phone: serializer.fromJson<String>(json['phone']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'label': serializer.toJson<String>(label),
      'phone': serializer.toJson<String>(phone),
      'isPrimary': serializer.toJson<bool>(isPrimary),
    };
  }

  EmergencyContactRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? label,
    String? phone,
    bool? isPrimary,
  }) => EmergencyContactRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    label: label ?? this.label,
    phone: phone ?? this.phone,
    isPrimary: isPrimary ?? this.isPrimary,
  );
  EmergencyContactRow copyWithCompanion(EmergencyContactsCompanion data) {
    return EmergencyContactRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      label: data.label.present ? data.label.value : this.label,
      phone: data.phone.present ? data.phone.value : this.phone,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmergencyContactRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('label: $label, ')
          ..write('phone: $phone, ')
          ..write('isPrimary: $isPrimary')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    label,
    phone,
    isPrimary,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmergencyContactRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.label == this.label &&
          other.phone == this.phone &&
          other.isPrimary == this.isPrimary);
}

class EmergencyContactsCompanion extends UpdateCompanion<EmergencyContactRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> label;
  final Value<String> phone;
  final Value<bool> isPrimary;
  final Value<int> rowid;
  const EmergencyContactsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.label = const Value.absent(),
    this.phone = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EmergencyContactsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String label,
    required String phone,
    this.isPrimary = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       label = Value(label),
       phone = Value(phone);
  static Insertable<EmergencyContactRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? label,
    Expression<String>? phone,
    Expression<bool>? isPrimary,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (label != null) 'label': label,
      if (phone != null) 'phone': phone,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EmergencyContactsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? label,
    Value<String>? phone,
    Value<bool>? isPrimary,
    Value<int>? rowid,
  }) {
    return EmergencyContactsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      label: label ?? this.label,
      phone: phone ?? this.phone,
      isPrimary: isPrimary ?? this.isPrimary,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmergencyContactsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('label: $label, ')
          ..write('phone: $phone, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('self'),
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityMeta = const VerificationMeta('entity');
  @override
  late final GeneratedColumn<String> entity = GeneratedColumn<String>(
    'entity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    action,
    entity,
    entityId,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('entity')) {
      context.handle(
        _entityMeta,
        entity.isAcceptableOrUnknown(data['entity']!, _entityMeta),
      );
    } else if (isInserting) {
      context.missing(_entityMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      entity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      ),
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLogRow extends DataClass implements Insertable<AuditLogRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// self | clinician | asha
  final String source;
  final String action;
  final String entity;
  final String? entityId;
  final DateTime at;
  const AuditLogRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.source,
    required this.action,
    required this.entity,
    this.entityId,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['source'] = Variable<String>(source);
    map['action'] = Variable<String>(action);
    map['entity'] = Variable<String>(entity);
    if (!nullToAbsent || entityId != null) {
      map['entity_id'] = Variable<String>(entityId);
    }
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      source: Value(source),
      action: Value(action),
      entity: Value(entity),
      entityId: entityId == null && nullToAbsent
          ? const Value.absent()
          : Value(entityId),
      at: Value(at),
    );
  }

  factory AuditLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      source: serializer.fromJson<String>(json['source']),
      action: serializer.fromJson<String>(json['action']),
      entity: serializer.fromJson<String>(json['entity']),
      entityId: serializer.fromJson<String?>(json['entityId']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'source': serializer.toJson<String>(source),
      'action': serializer.toJson<String>(action),
      'entity': serializer.toJson<String>(entity),
      'entityId': serializer.toJson<String?>(entityId),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  AuditLogRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? source,
    String? action,
    String? entity,
    Value<String?> entityId = const Value.absent(),
    DateTime? at,
  }) => AuditLogRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    source: source ?? this.source,
    action: action ?? this.action,
    entity: entity ?? this.entity,
    entityId: entityId.present ? entityId.value : this.entityId,
    at: at ?? this.at,
  );
  AuditLogRow copyWithCompanion(AuditLogsCompanion data) {
    return AuditLogRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      source: data.source.present ? data.source.value : this.source,
      action: data.action.present ? data.action.value : this.action,
      entity: data.entity.present ? data.entity.value : this.entity,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    source,
    action,
    entity,
    entityId,
    at,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.source == this.source &&
          other.action == this.action &&
          other.entity == this.entity &&
          other.entityId == this.entityId &&
          other.at == this.at);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLogRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> source;
  final Value<String> action;
  final Value<String> entity;
  final Value<String?> entityId;
  final Value<DateTime> at;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.action = const Value.absent(),
    this.entity = const Value.absent(),
    this.entityId = const Value.absent(),
    this.at = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.source = const Value.absent(),
    required String action,
    required String entity,
    this.entityId = const Value.absent(),
    required DateTime at,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       action = Value(action),
       entity = Value(entity),
       at = Value(at);
  static Insertable<AuditLogRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? source,
    Expression<String>? action,
    Expression<String>? entity,
    Expression<String>? entityId,
    Expression<DateTime>? at,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (source != null) 'source': source,
      if (action != null) 'action': action,
      if (entity != null) 'entity': entity,
      if (entityId != null) 'entity_id': entityId,
      if (at != null) 'at': at,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? source,
    Value<String>? action,
    Value<String>? entity,
    Value<String?>? entityId,
    Value<DateTime>? at,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      source: source ?? this.source,
      action: action ?? this.action,
      entity: entity ?? this.entity,
      entityId: entityId ?? this.entityId,
      at: at ?? this.at,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (entity.present) {
      map['entity'] = Variable<String>(entity.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('source: $source, ')
          ..write('action: $action, ')
          ..write('entity: $entity, ')
          ..write('entityId: $entityId, ')
          ..write('at: $at, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(AppSettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class AppSettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $ConsentRecordsTable consentRecords = $ConsentRecordsTable(this);
  late final $PregnanciesTable pregnancies = $PregnanciesTable(this);
  late final $MedicalHistoriesTable medicalHistories = $MedicalHistoriesTable(
    this,
  );
  late final $AncVisitsTable ancVisits = $AncVisitsTable(this);
  late final $HealthEntriesTable healthEntries = $HealthEntriesTable(this);
  late final $RemindersTable reminders = $RemindersTable(this);
  late final $BirthRecordsTable birthRecords = $BirthRecordsTable(this);
  late final $ChildrenTable children = $ChildrenTable(this);
  late final $ImmunisationDosesTable immunisationDoses =
      $ImmunisationDosesTable(this);
  late final $GrowthMeasurementsTable growthMeasurements =
      $GrowthMeasurementsTable(this);
  late final $MilestoneObservationsTable milestoneObservations =
      $MilestoneObservationsTable(this);
  late final $EmergencyContactsTable emergencyContacts =
      $EmergencyContactsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    consentRecords,
    pregnancies,
    medicalHistories,
    ancVisits,
    healthEntries,
    reminders,
    birthRecords,
    children,
    immunisationDoses,
    growthMeasurements,
    milestoneObservations,
    emergencyContacts,
    auditLogs,
    appSettings,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String displayName,
      Value<int?> ageYears,
      Value<String?> district,
      Value<String?> state,
      required String language,
      Value<String?> phone,
      Value<int> rowid,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> displayName,
      Value<int?> ageYears,
      Value<String?> district,
      Value<String?> state,
      Value<String> language,
      Value<String?> phone,
      Value<int> rowid,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ageYears => $composableBuilder(
    column: $table.ageYears,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get district => $composableBuilder(
    column: $table.district,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ageYears =>
      $composableBuilder(column: $table.ageYears, builder: (column) => column);

  GeneratedColumn<String> get district =>
      $composableBuilder(column: $table.district, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfileRow,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfileRow,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
          ),
          UserProfileRow,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<int?> ageYears = const Value.absent(),
                Value<String?> district = const Value.absent(),
                Value<String?> state = const Value.absent(),
                Value<String> language = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                displayName: displayName,
                ageYears: ageYears,
                district: district,
                state: state,
                language: language,
                phone: phone,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String displayName,
                Value<int?> ageYears = const Value.absent(),
                Value<String?> district = const Value.absent(),
                Value<String?> state = const Value.absent(),
                required String language,
                Value<String?> phone = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                displayName: displayName,
                ageYears: ageYears,
                district: district,
                state: state,
                language: language,
                phone: phone,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfileRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfileRow,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfileRow,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
      ),
      UserProfileRow,
      PrefetchHooks Function()
    >;
typedef $$ConsentRecordsTableCreateCompanionBuilder =
    ConsentRecordsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String consentVersion,
      required String purposes,
      required DateTime grantedAt,
      Value<DateTime?> withdrawnAt,
      Value<int> rowid,
    });
typedef $$ConsentRecordsTableUpdateCompanionBuilder =
    ConsentRecordsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> consentVersion,
      Value<String> purposes,
      Value<DateTime> grantedAt,
      Value<DateTime?> withdrawnAt,
      Value<int> rowid,
    });

class $$ConsentRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purposes => $composableBuilder(
    column: $table.purposes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get grantedAt => $composableBuilder(
    column: $table.grantedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get withdrawnAt => $composableBuilder(
    column: $table.withdrawnAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConsentRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purposes => $composableBuilder(
    column: $table.purposes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get grantedAt => $composableBuilder(
    column: $table.grantedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get withdrawnAt => $composableBuilder(
    column: $table.withdrawnAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConsentRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConsentRecordsTable> {
  $$ConsentRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get purposes =>
      $composableBuilder(column: $table.purposes, builder: (column) => column);

  GeneratedColumn<DateTime> get grantedAt =>
      $composableBuilder(column: $table.grantedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get withdrawnAt => $composableBuilder(
    column: $table.withdrawnAt,
    builder: (column) => column,
  );
}

class $$ConsentRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConsentRecordsTable,
          ConsentRow,
          $$ConsentRecordsTableFilterComposer,
          $$ConsentRecordsTableOrderingComposer,
          $$ConsentRecordsTableAnnotationComposer,
          $$ConsentRecordsTableCreateCompanionBuilder,
          $$ConsentRecordsTableUpdateCompanionBuilder,
          (
            ConsentRow,
            BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRow>,
          ),
          ConsentRow,
          PrefetchHooks Function()
        > {
  $$ConsentRecordsTableTableManager(
    _$AppDatabase db,
    $ConsentRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsentRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsentRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsentRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> consentVersion = const Value.absent(),
                Value<String> purposes = const Value.absent(),
                Value<DateTime> grantedAt = const Value.absent(),
                Value<DateTime?> withdrawnAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsentRecordsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                consentVersion: consentVersion,
                purposes: purposes,
                grantedAt: grantedAt,
                withdrawnAt: withdrawnAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String consentVersion,
                required String purposes,
                required DateTime grantedAt,
                Value<DateTime?> withdrawnAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConsentRecordsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                consentVersion: consentVersion,
                purposes: purposes,
                grantedAt: grantedAt,
                withdrawnAt: withdrawnAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConsentRecordsTable, ConsentRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConsentRecordsTable,
                    ConsentRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConsentRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConsentRecordsTable,
      ConsentRow,
      $$ConsentRecordsTableFilterComposer,
      $$ConsentRecordsTableOrderingComposer,
      $$ConsentRecordsTableAnnotationComposer,
      $$ConsentRecordsTableCreateCompanionBuilder,
      $$ConsentRecordsTableUpdateCompanionBuilder,
      (
        ConsentRow,
        BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRow>,
      ),
      ConsentRow,
      PrefetchHooks Function()
    >;
typedef $$PregnanciesTableCreateCompanionBuilder =
    PregnanciesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<LocalDate?> lmpDate,
      Value<LocalDate?> eddLmp,
      Value<LocalDate?> eddClinician,
      required String eddSource,
      Value<int?> gravida,
      Value<int?> para,
      Value<String> status,
      Value<LocalDate?> outcomeDate,
      Value<bool?> tdWithinThreeYears,
      Value<int> rowid,
    });
typedef $$PregnanciesTableUpdateCompanionBuilder =
    PregnanciesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<LocalDate?> lmpDate,
      Value<LocalDate?> eddLmp,
      Value<LocalDate?> eddClinician,
      Value<String> eddSource,
      Value<int?> gravida,
      Value<int?> para,
      Value<String> status,
      Value<LocalDate?> outcomeDate,
      Value<bool?> tdWithinThreeYears,
      Value<int> rowid,
    });

class $$PregnanciesTableFilterComposer
    extends Composer<_$AppDatabase, $PregnanciesTable> {
  $$PregnanciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get lmpDate =>
      $composableBuilder(
        column: $table.lmpDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get eddLmp =>
      $composableBuilder(
        column: $table.eddLmp,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String>
  get eddClinician => $composableBuilder(
    column: $table.eddClinician,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get eddSource => $composableBuilder(
    column: $table.eddSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gravida => $composableBuilder(
    column: $table.gravida,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get para => $composableBuilder(
    column: $table.para,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String>
  get outcomeDate => $composableBuilder(
    column: $table.outcomeDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get tdWithinThreeYears => $composableBuilder(
    column: $table.tdWithinThreeYears,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PregnanciesTableOrderingComposer
    extends Composer<_$AppDatabase, $PregnanciesTable> {
  $$PregnanciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lmpDate => $composableBuilder(
    column: $table.lmpDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eddLmp => $composableBuilder(
    column: $table.eddLmp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eddClinician => $composableBuilder(
    column: $table.eddClinician,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eddSource => $composableBuilder(
    column: $table.eddSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gravida => $composableBuilder(
    column: $table.gravida,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get para => $composableBuilder(
    column: $table.para,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcomeDate => $composableBuilder(
    column: $table.outcomeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tdWithinThreeYears => $composableBuilder(
    column: $table.tdWithinThreeYears,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PregnanciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PregnanciesTable> {
  $$PregnanciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get lmpDate =>
      $composableBuilder(column: $table.lmpDate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get eddLmp =>
      $composableBuilder(column: $table.eddLmp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get eddClinician =>
      $composableBuilder(
        column: $table.eddClinician,
        builder: (column) => column,
      );

  GeneratedColumn<String> get eddSource =>
      $composableBuilder(column: $table.eddSource, builder: (column) => column);

  GeneratedColumn<int> get gravida =>
      $composableBuilder(column: $table.gravida, builder: (column) => column);

  GeneratedColumn<int> get para =>
      $composableBuilder(column: $table.para, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate?, String> get outcomeDate =>
      $composableBuilder(
        column: $table.outcomeDate,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get tdWithinThreeYears => $composableBuilder(
    column: $table.tdWithinThreeYears,
    builder: (column) => column,
  );
}

class $$PregnanciesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PregnanciesTable,
          PregnancyRow,
          $$PregnanciesTableFilterComposer,
          $$PregnanciesTableOrderingComposer,
          $$PregnanciesTableAnnotationComposer,
          $$PregnanciesTableCreateCompanionBuilder,
          $$PregnanciesTableUpdateCompanionBuilder,
          (
            PregnancyRow,
            BaseReferences<_$AppDatabase, $PregnanciesTable, PregnancyRow>,
          ),
          PregnancyRow,
          PrefetchHooks Function()
        > {
  $$PregnanciesTableTableManager(_$AppDatabase db, $PregnanciesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PregnanciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PregnanciesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PregnanciesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<LocalDate?> lmpDate = const Value.absent(),
                Value<LocalDate?> eddLmp = const Value.absent(),
                Value<LocalDate?> eddClinician = const Value.absent(),
                Value<String> eddSource = const Value.absent(),
                Value<int?> gravida = const Value.absent(),
                Value<int?> para = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<LocalDate?> outcomeDate = const Value.absent(),
                Value<bool?> tdWithinThreeYears = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PregnanciesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                lmpDate: lmpDate,
                eddLmp: eddLmp,
                eddClinician: eddClinician,
                eddSource: eddSource,
                gravida: gravida,
                para: para,
                status: status,
                outcomeDate: outcomeDate,
                tdWithinThreeYears: tdWithinThreeYears,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<LocalDate?> lmpDate = const Value.absent(),
                Value<LocalDate?> eddLmp = const Value.absent(),
                Value<LocalDate?> eddClinician = const Value.absent(),
                required String eddSource,
                Value<int?> gravida = const Value.absent(),
                Value<int?> para = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<LocalDate?> outcomeDate = const Value.absent(),
                Value<bool?> tdWithinThreeYears = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PregnanciesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                lmpDate: lmpDate,
                eddLmp: eddLmp,
                eddClinician: eddClinician,
                eddSource: eddSource,
                gravida: gravida,
                para: para,
                status: status,
                outcomeDate: outcomeDate,
                tdWithinThreeYears: tdWithinThreeYears,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PregnanciesTable, PregnancyRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PregnanciesTable,
                    PregnancyRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PregnanciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PregnanciesTable,
      PregnancyRow,
      $$PregnanciesTableFilterComposer,
      $$PregnanciesTableOrderingComposer,
      $$PregnanciesTableAnnotationComposer,
      $$PregnanciesTableCreateCompanionBuilder,
      $$PregnanciesTableUpdateCompanionBuilder,
      (
        PregnancyRow,
        BaseReferences<_$AppDatabase, $PregnanciesTable, PregnancyRow>,
      ),
      PregnancyRow,
      PrefetchHooks Function()
    >;
typedef $$MedicalHistoriesTableCreateCompanionBuilder =
    MedicalHistoriesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String?> conditions,
      Value<String?> allergies,
      Value<String?> reportedMedicines,
      Value<String?> previousComplications,
      Value<int> rowid,
    });
typedef $$MedicalHistoriesTableUpdateCompanionBuilder =
    MedicalHistoriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String?> conditions,
      Value<String?> allergies,
      Value<String?> reportedMedicines,
      Value<String?> previousComplications,
      Value<int> rowid,
    });

class $$MedicalHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $MedicalHistoriesTable> {
  $$MedicalHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reportedMedicines => $composableBuilder(
    column: $table.reportedMedicines,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousComplications => $composableBuilder(
    column: $table.previousComplications,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicalHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicalHistoriesTable> {
  $$MedicalHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reportedMedicines => $composableBuilder(
    column: $table.reportedMedicines,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousComplications => $composableBuilder(
    column: $table.previousComplications,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicalHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicalHistoriesTable> {
  $$MedicalHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get conditions => $composableBuilder(
    column: $table.conditions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get reportedMedicines => $composableBuilder(
    column: $table.reportedMedicines,
    builder: (column) => column,
  );

  GeneratedColumn<String> get previousComplications => $composableBuilder(
    column: $table.previousComplications,
    builder: (column) => column,
  );
}

class $$MedicalHistoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicalHistoriesTable,
          MedicalHistoryRow,
          $$MedicalHistoriesTableFilterComposer,
          $$MedicalHistoriesTableOrderingComposer,
          $$MedicalHistoriesTableAnnotationComposer,
          $$MedicalHistoriesTableCreateCompanionBuilder,
          $$MedicalHistoriesTableUpdateCompanionBuilder,
          (
            MedicalHistoryRow,
            BaseReferences<
              _$AppDatabase,
              $MedicalHistoriesTable,
              MedicalHistoryRow
            >,
          ),
          MedicalHistoryRow,
          PrefetchHooks Function()
        > {
  $$MedicalHistoriesTableTableManager(
    _$AppDatabase db,
    $MedicalHistoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicalHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicalHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicalHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> conditions = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> reportedMedicines = const Value.absent(),
                Value<String?> previousComplications = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicalHistoriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                conditions: conditions,
                allergies: allergies,
                reportedMedicines: reportedMedicines,
                previousComplications: previousComplications,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> conditions = const Value.absent(),
                Value<String?> allergies = const Value.absent(),
                Value<String?> reportedMedicines = const Value.absent(),
                Value<String?> previousComplications = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicalHistoriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                conditions: conditions,
                allergies: allergies,
                reportedMedicines: reportedMedicines,
                previousComplications: previousComplications,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicalHistoriesTable, MedicalHistoryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MedicalHistoriesTable,
                    MedicalHistoryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicalHistoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicalHistoriesTable,
      MedicalHistoryRow,
      $$MedicalHistoriesTableFilterComposer,
      $$MedicalHistoriesTableOrderingComposer,
      $$MedicalHistoriesTableAnnotationComposer,
      $$MedicalHistoriesTableCreateCompanionBuilder,
      $$MedicalHistoriesTableUpdateCompanionBuilder,
      (
        MedicalHistoryRow,
        BaseReferences<
          _$AppDatabase,
          $MedicalHistoriesTable,
          MedicalHistoryRow
        >,
      ),
      MedicalHistoryRow,
      PrefetchHooks Function()
    >;
typedef $$AncVisitsTableCreateCompanionBuilder = AncVisitsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  required LocalDate scheduledDate,
  Value<LocalDate?> completedDate,
  required String type,
  Value<String?> notes,
  Value<String?> clinicianAdvice,
  Value<int> rowid,
});
typedef $$AncVisitsTableUpdateCompanionBuilder = AncVisitsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  Value<LocalDate> scheduledDate,
  Value<LocalDate?> completedDate,
  Value<String> type,
  Value<String?> notes,
  Value<String?> clinicianAdvice,
  Value<int> rowid,
});

class $$AncVisitsTableFilterComposer
    extends Composer<_$AppDatabase, $AncVisitsTable> {
  $$AncVisitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String>
  get completedDate => $composableBuilder(
    column: $table.completedDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinicianAdvice => $composableBuilder(
    column: $table.clinicianAdvice,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AncVisitsTableOrderingComposer
    extends Composer<_$AppDatabase, $AncVisitsTable> {
  $$AncVisitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedDate => $composableBuilder(
    column: $table.completedDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicianAdvice => $composableBuilder(
    column: $table.clinicianAdvice,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AncVisitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AncVisitsTable> {
  $$AncVisitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get scheduledDate =>
      $composableBuilder(
        column: $table.scheduledDate,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<LocalDate?, String> get completedDate =>
      $composableBuilder(
        column: $table.completedDate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get clinicianAdvice => $composableBuilder(
    column: $table.clinicianAdvice,
    builder: (column) => column,
  );
}

class $$AncVisitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AncVisitsTable,
          AncVisitRow,
          $$AncVisitsTableFilterComposer,
          $$AncVisitsTableOrderingComposer,
          $$AncVisitsTableAnnotationComposer,
          $$AncVisitsTableCreateCompanionBuilder,
          $$AncVisitsTableUpdateCompanionBuilder,
          (
            AncVisitRow,
            BaseReferences<_$AppDatabase, $AncVisitsTable, AncVisitRow>,
          ),
          AncVisitRow,
          PrefetchHooks Function()
        > {
  $$AncVisitsTableTableManager(_$AppDatabase db, $AncVisitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AncVisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AncVisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AncVisitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<LocalDate> scheduledDate = const Value.absent(),
                Value<LocalDate?> completedDate = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> clinicianAdvice = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AncVisitsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                scheduledDate: scheduledDate,
                completedDate: completedDate,
                type: type,
                notes: notes,
                clinicianAdvice: clinicianAdvice,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required LocalDate scheduledDate,
                Value<LocalDate?> completedDate = const Value.absent(),
                required String type,
                Value<String?> notes = const Value.absent(),
                Value<String?> clinicianAdvice = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AncVisitsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                scheduledDate: scheduledDate,
                completedDate: completedDate,
                type: type,
                notes: notes,
                clinicianAdvice: clinicianAdvice,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AncVisitsTable, AncVisitRow>(table),
                  BaseReferences<_$AppDatabase, $AncVisitsTable, AncVisitRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AncVisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AncVisitsTable,
      AncVisitRow,
      $$AncVisitsTableFilterComposer,
      $$AncVisitsTableOrderingComposer,
      $$AncVisitsTableAnnotationComposer,
      $$AncVisitsTableCreateCompanionBuilder,
      $$AncVisitsTableUpdateCompanionBuilder,
      (
        AncVisitRow,
        BaseReferences<_$AppDatabase, $AncVisitsTable, AncVisitRow>,
      ),
      AncVisitRow,
      PrefetchHooks Function()
    >;
typedef $$HealthEntriesTableCreateCompanionBuilder =
    HealthEntriesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String type,
      required String valueJson,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$HealthEntriesTableUpdateCompanionBuilder =
    HealthEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> type,
      Value<String> valueJson,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

class $$HealthEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $HealthEntriesTable> {
  $$HealthEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthEntriesTable> {
  $$HealthEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valueJson => $composableBuilder(
    column: $table.valueJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthEntriesTable> {
  $$HealthEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get valueJson =>
      $composableBuilder(column: $table.valueJson, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );
}

class $$HealthEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthEntriesTable,
          HealthEntryRow,
          $$HealthEntriesTableFilterComposer,
          $$HealthEntriesTableOrderingComposer,
          $$HealthEntriesTableAnnotationComposer,
          $$HealthEntriesTableCreateCompanionBuilder,
          $$HealthEntriesTableUpdateCompanionBuilder,
          (
            HealthEntryRow,
            BaseReferences<_$AppDatabase, $HealthEntriesTable, HealthEntryRow>,
          ),
          HealthEntryRow,
          PrefetchHooks Function()
        > {
  $$HealthEntriesTableTableManager(_$AppDatabase db, $HealthEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> valueJson = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthEntriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                type: type,
                valueJson: valueJson,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String type,
                required String valueJson,
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => HealthEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                type: type,
                valueJson: valueJson,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HealthEntriesTable, HealthEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HealthEntriesTable,
                    HealthEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthEntriesTable,
      HealthEntryRow,
      $$HealthEntriesTableFilterComposer,
      $$HealthEntriesTableOrderingComposer,
      $$HealthEntriesTableAnnotationComposer,
      $$HealthEntriesTableCreateCompanionBuilder,
      $$HealthEntriesTableUpdateCompanionBuilder,
      (
        HealthEntryRow,
        BaseReferences<_$AppDatabase, $HealthEntriesTable, HealthEntryRow>,
      ),
      HealthEntryRow,
      PrefetchHooks Function()
    >;
typedef $$RemindersTableCreateCompanionBuilder = RemindersCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  required String kind,
  Value<String?> refId,
  required DateTime dueAt,
  required String priority,
  Value<String> status,
  Value<DateTime?> snoozedUntil,
  Value<String?> note,
  Value<int> rowid,
});
typedef $$RemindersTableUpdateCompanionBuilder = RemindersCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  Value<String> kind,
  Value<String?> refId,
  Value<DateTime> dueAt,
  Value<String> priority,
  Value<String> status,
  Value<DateTime?> snoozedUntil,
  Value<String?> note,
  Value<int> rowid,
});

class $$RemindersTableFilterComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $RemindersTable> {
  $$RemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<DateTime> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get snoozedUntil => $composableBuilder(
    column: $table.snoozedUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$RemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RemindersTable,
          ReminderRow,
          $$RemindersTableFilterComposer,
          $$RemindersTableOrderingComposer,
          $$RemindersTableAnnotationComposer,
          $$RemindersTableCreateCompanionBuilder,
          $$RemindersTableUpdateCompanionBuilder,
          (
            ReminderRow,
            BaseReferences<_$AppDatabase, $RemindersTable, ReminderRow>,
          ),
          ReminderRow,
          PrefetchHooks Function()
        > {
  $$RemindersTableTableManager(_$AppDatabase db, $RemindersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<DateTime> dueAt = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                kind: kind,
                refId: refId,
                dueAt: dueAt,
                priority: priority,
                status: status,
                snoozedUntil: snoozedUntil,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String kind,
                Value<String?> refId = const Value.absent(),
                required DateTime dueAt,
                required String priority,
                Value<String> status = const Value.absent(),
                Value<DateTime?> snoozedUntil = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RemindersCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                kind: kind,
                refId: refId,
                dueAt: dueAt,
                priority: priority,
                status: status,
                snoozedUntil: snoozedUntil,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RemindersTable, ReminderRow>(table),
                  BaseReferences<_$AppDatabase, $RemindersTable, ReminderRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RemindersTable,
      ReminderRow,
      $$RemindersTableFilterComposer,
      $$RemindersTableOrderingComposer,
      $$RemindersTableAnnotationComposer,
      $$RemindersTableCreateCompanionBuilder,
      $$RemindersTableUpdateCompanionBuilder,
      (
        ReminderRow,
        BaseReferences<_$AppDatabase, $RemindersTable, ReminderRow>,
      ),
      ReminderRow,
      PrefetchHooks Function()
    >;
typedef $$BirthRecordsTableCreateCompanionBuilder =
    BirthRecordsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required LocalDate dateOfBirth,
      required int gestationalAgeWeeksAtBirth,
      required int gestationalAgeDaysAtBirth,
      Value<int?> birthWeightGrams,
      required String sex,
      Value<String?> deliveryPlace,
      Value<String?> deliveryType,
      Value<int> rowid,
    });
typedef $$BirthRecordsTableUpdateCompanionBuilder =
    BirthRecordsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<LocalDate> dateOfBirth,
      Value<int> gestationalAgeWeeksAtBirth,
      Value<int> gestationalAgeDaysAtBirth,
      Value<int?> birthWeightGrams,
      Value<String> sex,
      Value<String?> deliveryPlace,
      Value<String?> deliveryType,
      Value<int> rowid,
    });

class $$BirthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $BirthRecordsTable> {
  $$BirthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get gestationalAgeWeeksAtBirth => $composableBuilder(
    column: $table.gestationalAgeWeeksAtBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryPlace => $composableBuilder(
    column: $table.deliveryPlace,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryType => $composableBuilder(
    column: $table.deliveryType,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BirthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $BirthRecordsTable> {
  $$BirthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gestationalAgeWeeksAtBirth => $composableBuilder(
    column: $table.gestationalAgeWeeksAtBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryPlace => $composableBuilder(
    column: $table.deliveryPlace,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryType => $composableBuilder(
    column: $table.deliveryType,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BirthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BirthRecordsTable> {
  $$BirthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get dateOfBirth =>
      $composableBuilder(
        column: $table.dateOfBirth,
        builder: (column) => column,
      );

  GeneratedColumn<int> get gestationalAgeWeeksAtBirth => $composableBuilder(
    column: $table.gestationalAgeWeeksAtBirth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => column,
  );

  GeneratedColumn<int> get birthWeightGrams => $composableBuilder(
    column: $table.birthWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get deliveryPlace => $composableBuilder(
    column: $table.deliveryPlace,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveryType => $composableBuilder(
    column: $table.deliveryType,
    builder: (column) => column,
  );
}

class $$BirthRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BirthRecordsTable,
          BirthRecordRow,
          $$BirthRecordsTableFilterComposer,
          $$BirthRecordsTableOrderingComposer,
          $$BirthRecordsTableAnnotationComposer,
          $$BirthRecordsTableCreateCompanionBuilder,
          $$BirthRecordsTableUpdateCompanionBuilder,
          (
            BirthRecordRow,
            BaseReferences<_$AppDatabase, $BirthRecordsTable, BirthRecordRow>,
          ),
          BirthRecordRow,
          PrefetchHooks Function()
        > {
  $$BirthRecordsTableTableManager(_$AppDatabase db, $BirthRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BirthRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BirthRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BirthRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<LocalDate> dateOfBirth = const Value.absent(),
                Value<int> gestationalAgeWeeksAtBirth = const Value.absent(),
                Value<int> gestationalAgeDaysAtBirth = const Value.absent(),
                Value<int?> birthWeightGrams = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<String?> deliveryPlace = const Value.absent(),
                Value<String?> deliveryType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BirthRecordsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                dateOfBirth: dateOfBirth,
                gestationalAgeWeeksAtBirth: gestationalAgeWeeksAtBirth,
                gestationalAgeDaysAtBirth: gestationalAgeDaysAtBirth,
                birthWeightGrams: birthWeightGrams,
                sex: sex,
                deliveryPlace: deliveryPlace,
                deliveryType: deliveryType,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required LocalDate dateOfBirth,
                required int gestationalAgeWeeksAtBirth,
                required int gestationalAgeDaysAtBirth,
                Value<int?> birthWeightGrams = const Value.absent(),
                required String sex,
                Value<String?> deliveryPlace = const Value.absent(),
                Value<String?> deliveryType = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BirthRecordsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                dateOfBirth: dateOfBirth,
                gestationalAgeWeeksAtBirth: gestationalAgeWeeksAtBirth,
                gestationalAgeDaysAtBirth: gestationalAgeDaysAtBirth,
                birthWeightGrams: birthWeightGrams,
                sex: sex,
                deliveryPlace: deliveryPlace,
                deliveryType: deliveryType,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BirthRecordsTable, BirthRecordRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BirthRecordsTable,
                    BirthRecordRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BirthRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BirthRecordsTable,
      BirthRecordRow,
      $$BirthRecordsTableFilterComposer,
      $$BirthRecordsTableOrderingComposer,
      $$BirthRecordsTableAnnotationComposer,
      $$BirthRecordsTableCreateCompanionBuilder,
      $$BirthRecordsTableUpdateCompanionBuilder,
      (
        BirthRecordRow,
        BaseReferences<_$AppDatabase, $BirthRecordsTable, BirthRecordRow>,
      ),
      BirthRecordRow,
      PrefetchHooks Function()
    >;
typedef $$ChildrenTableCreateCompanionBuilder = ChildrenCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  required String name,
  required LocalDate dateOfBirth,
  required String sex,
  Value<String?> birthRecordId,
  Value<int?> gestationalAgeDaysAtBirth,
  Value<bool> jeOffered,
  Value<int> rowid,
});
typedef $$ChildrenTableUpdateCompanionBuilder = ChildrenCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  Value<String> name,
  Value<LocalDate> dateOfBirth,
  Value<String> sex,
  Value<String?> birthRecordId,
  Value<int?> gestationalAgeDaysAtBirth,
  Value<bool> jeOffered,
  Value<int> rowid,
});

class $$ChildrenTableFilterComposer
    extends Composer<_$AppDatabase, $ChildrenTable> {
  $$ChildrenTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String>
  get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get birthRecordId => $composableBuilder(
    column: $table.birthRecordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get jeOffered => $composableBuilder(
    column: $table.jeOffered,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChildrenTableOrderingComposer
    extends Composer<_$AppDatabase, $ChildrenTable> {
  $$ChildrenTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get birthRecordId => $composableBuilder(
    column: $table.birthRecordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get jeOffered => $composableBuilder(
    column: $table.jeOffered,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChildrenTableAnnotationComposer
    extends Composer<_$AppDatabase, $ChildrenTable> {
  $$ChildrenTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get dateOfBirth =>
      $composableBuilder(
        column: $table.dateOfBirth,
        builder: (column) => column,
      );

  GeneratedColumn<String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumn<String> get birthRecordId => $composableBuilder(
    column: $table.birthRecordId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get gestationalAgeDaysAtBirth => $composableBuilder(
    column: $table.gestationalAgeDaysAtBirth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get jeOffered =>
      $composableBuilder(column: $table.jeOffered, builder: (column) => column);
}

class $$ChildrenTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChildrenTable,
          ChildRow,
          $$ChildrenTableFilterComposer,
          $$ChildrenTableOrderingComposer,
          $$ChildrenTableAnnotationComposer,
          $$ChildrenTableCreateCompanionBuilder,
          $$ChildrenTableUpdateCompanionBuilder,
          (ChildRow, BaseReferences<_$AppDatabase, $ChildrenTable, ChildRow>),
          ChildRow,
          PrefetchHooks Function()
        > {
  $$ChildrenTableTableManager(_$AppDatabase db, $ChildrenTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChildrenTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChildrenTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChildrenTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<LocalDate> dateOfBirth = const Value.absent(),
                Value<String> sex = const Value.absent(),
                Value<String?> birthRecordId = const Value.absent(),
                Value<int?> gestationalAgeDaysAtBirth = const Value.absent(),
                Value<bool> jeOffered = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChildrenCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                name: name,
                dateOfBirth: dateOfBirth,
                sex: sex,
                birthRecordId: birthRecordId,
                gestationalAgeDaysAtBirth: gestationalAgeDaysAtBirth,
                jeOffered: jeOffered,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String name,
                required LocalDate dateOfBirth,
                required String sex,
                Value<String?> birthRecordId = const Value.absent(),
                Value<int?> gestationalAgeDaysAtBirth = const Value.absent(),
                Value<bool> jeOffered = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChildrenCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                name: name,
                dateOfBirth: dateOfBirth,
                sex: sex,
                birthRecordId: birthRecordId,
                gestationalAgeDaysAtBirth: gestationalAgeDaysAtBirth,
                jeOffered: jeOffered,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChildrenTable, ChildRow>(table),
                  BaseReferences<_$AppDatabase, $ChildrenTable, ChildRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChildrenTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChildrenTable,
      ChildRow,
      $$ChildrenTableFilterComposer,
      $$ChildrenTableOrderingComposer,
      $$ChildrenTableAnnotationComposer,
      $$ChildrenTableCreateCompanionBuilder,
      $$ChildrenTableUpdateCompanionBuilder,
      (ChildRow, BaseReferences<_$AppDatabase, $ChildrenTable, ChildRow>),
      ChildRow,
      PrefetchHooks Function()
    >;
typedef $$ImmunisationDosesTableCreateCompanionBuilder =
    ImmunisationDosesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String?> childId,
      Value<String?> pregnancyId,
      required String vaccineCode,
      Value<int> doseNumber,
      Value<LocalDate?> givenDate,
      Value<String?> batchNo,
      Value<String?> place,
      Value<bool> recordedFromCard,
      Value<int> rowid,
    });
typedef $$ImmunisationDosesTableUpdateCompanionBuilder =
    ImmunisationDosesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String?> childId,
      Value<String?> pregnancyId,
      Value<String> vaccineCode,
      Value<int> doseNumber,
      Value<LocalDate?> givenDate,
      Value<String?> batchNo,
      Value<String?> place,
      Value<bool> recordedFromCard,
      Value<int> rowid,
    });

class $$ImmunisationDosesTableFilterComposer
    extends Composer<_$AppDatabase, $ImmunisationDosesTable> {
  $$ImmunisationDosesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pregnancyId => $composableBuilder(
    column: $table.pregnancyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vaccineCode => $composableBuilder(
    column: $table.vaccineCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doseNumber => $composableBuilder(
    column: $table.doseNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate?, LocalDate, String> get givenDate =>
      $composableBuilder(
        column: $table.givenDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get recordedFromCard => $composableBuilder(
    column: $table.recordedFromCard,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ImmunisationDosesTableOrderingComposer
    extends Composer<_$AppDatabase, $ImmunisationDosesTable> {
  $$ImmunisationDosesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pregnancyId => $composableBuilder(
    column: $table.pregnancyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vaccineCode => $composableBuilder(
    column: $table.vaccineCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doseNumber => $composableBuilder(
    column: $table.doseNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get givenDate => $composableBuilder(
    column: $table.givenDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchNo => $composableBuilder(
    column: $table.batchNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get place => $composableBuilder(
    column: $table.place,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get recordedFromCard => $composableBuilder(
    column: $table.recordedFromCard,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ImmunisationDosesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ImmunisationDosesTable> {
  $$ImmunisationDosesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get pregnancyId => $composableBuilder(
    column: $table.pregnancyId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get vaccineCode => $composableBuilder(
    column: $table.vaccineCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get doseNumber => $composableBuilder(
    column: $table.doseNumber,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LocalDate?, String> get givenDate =>
      $composableBuilder(column: $table.givenDate, builder: (column) => column);

  GeneratedColumn<String> get batchNo =>
      $composableBuilder(column: $table.batchNo, builder: (column) => column);

  GeneratedColumn<String> get place =>
      $composableBuilder(column: $table.place, builder: (column) => column);

  GeneratedColumn<bool> get recordedFromCard => $composableBuilder(
    column: $table.recordedFromCard,
    builder: (column) => column,
  );
}

class $$ImmunisationDosesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ImmunisationDosesTable,
          ImmunisationDoseRow,
          $$ImmunisationDosesTableFilterComposer,
          $$ImmunisationDosesTableOrderingComposer,
          $$ImmunisationDosesTableAnnotationComposer,
          $$ImmunisationDosesTableCreateCompanionBuilder,
          $$ImmunisationDosesTableUpdateCompanionBuilder,
          (
            ImmunisationDoseRow,
            BaseReferences<
              _$AppDatabase,
              $ImmunisationDosesTable,
              ImmunisationDoseRow
            >,
          ),
          ImmunisationDoseRow,
          PrefetchHooks Function()
        > {
  $$ImmunisationDosesTableTableManager(
    _$AppDatabase db,
    $ImmunisationDosesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ImmunisationDosesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ImmunisationDosesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ImmunisationDosesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> childId = const Value.absent(),
                Value<String?> pregnancyId = const Value.absent(),
                Value<String> vaccineCode = const Value.absent(),
                Value<int> doseNumber = const Value.absent(),
                Value<LocalDate?> givenDate = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<String?> place = const Value.absent(),
                Value<bool> recordedFromCard = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImmunisationDosesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                pregnancyId: pregnancyId,
                vaccineCode: vaccineCode,
                doseNumber: doseNumber,
                givenDate: givenDate,
                batchNo: batchNo,
                place: place,
                recordedFromCard: recordedFromCard,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> childId = const Value.absent(),
                Value<String?> pregnancyId = const Value.absent(),
                required String vaccineCode,
                Value<int> doseNumber = const Value.absent(),
                Value<LocalDate?> givenDate = const Value.absent(),
                Value<String?> batchNo = const Value.absent(),
                Value<String?> place = const Value.absent(),
                Value<bool> recordedFromCard = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ImmunisationDosesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                pregnancyId: pregnancyId,
                vaccineCode: vaccineCode,
                doseNumber: doseNumber,
                givenDate: givenDate,
                batchNo: batchNo,
                place: place,
                recordedFromCard: recordedFromCard,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ImmunisationDosesTable, ImmunisationDoseRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $ImmunisationDosesTable,
                    ImmunisationDoseRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ImmunisationDosesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ImmunisationDosesTable,
      ImmunisationDoseRow,
      $$ImmunisationDosesTableFilterComposer,
      $$ImmunisationDosesTableOrderingComposer,
      $$ImmunisationDosesTableAnnotationComposer,
      $$ImmunisationDosesTableCreateCompanionBuilder,
      $$ImmunisationDosesTableUpdateCompanionBuilder,
      (
        ImmunisationDoseRow,
        BaseReferences<
          _$AppDatabase,
          $ImmunisationDosesTable,
          ImmunisationDoseRow
        >,
      ),
      ImmunisationDoseRow,
      PrefetchHooks Function()
    >;
typedef $$GrowthMeasurementsTableCreateCompanionBuilder =
    GrowthMeasurementsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String childId,
      required LocalDate measuredOn,
      Value<double?> weightKg,
      Value<double?> lengthHeightCm,
      Value<double?> headCircumferenceCm,
      Value<int> rowid,
    });
typedef $$GrowthMeasurementsTableUpdateCompanionBuilder =
    GrowthMeasurementsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> childId,
      Value<LocalDate> measuredOn,
      Value<double?> weightKg,
      Value<double?> lengthHeightCm,
      Value<double?> headCircumferenceCm,
      Value<int> rowid,
    });

class $$GrowthMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $GrowthMeasurementsTable> {
  $$GrowthMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get measuredOn =>
      $composableBuilder(
        column: $table.measuredOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lengthHeightCm => $composableBuilder(
    column: $table.lengthHeightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GrowthMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrowthMeasurementsTable> {
  $$GrowthMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get measuredOn => $composableBuilder(
    column: $table.measuredOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lengthHeightCm => $composableBuilder(
    column: $table.lengthHeightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GrowthMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrowthMeasurementsTable> {
  $$GrowthMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LocalDate, String> get measuredOn =>
      $composableBuilder(
        column: $table.measuredOn,
        builder: (column) => column,
      );

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get lengthHeightCm => $composableBuilder(
    column: $table.lengthHeightCm,
    builder: (column) => column,
  );

  GeneratedColumn<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => column,
  );
}

class $$GrowthMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrowthMeasurementsTable,
          GrowthMeasurementRow,
          $$GrowthMeasurementsTableFilterComposer,
          $$GrowthMeasurementsTableOrderingComposer,
          $$GrowthMeasurementsTableAnnotationComposer,
          $$GrowthMeasurementsTableCreateCompanionBuilder,
          $$GrowthMeasurementsTableUpdateCompanionBuilder,
          (
            GrowthMeasurementRow,
            BaseReferences<
              _$AppDatabase,
              $GrowthMeasurementsTable,
              GrowthMeasurementRow
            >,
          ),
          GrowthMeasurementRow,
          PrefetchHooks Function()
        > {
  $$GrowthMeasurementsTableTableManager(
    _$AppDatabase db,
    $GrowthMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrowthMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrowthMeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrowthMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<LocalDate> measuredOn = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> lengthHeightCm = const Value.absent(),
                Value<double?> headCircumferenceCm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GrowthMeasurementsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                measuredOn: measuredOn,
                weightKg: weightKg,
                lengthHeightCm: lengthHeightCm,
                headCircumferenceCm: headCircumferenceCm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String childId,
                required LocalDate measuredOn,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> lengthHeightCm = const Value.absent(),
                Value<double?> headCircumferenceCm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GrowthMeasurementsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                measuredOn: measuredOn,
                weightKg: weightKg,
                lengthHeightCm: lengthHeightCm,
                headCircumferenceCm: headCircumferenceCm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GrowthMeasurementsTable, GrowthMeasurementRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $GrowthMeasurementsTable,
                    GrowthMeasurementRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GrowthMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrowthMeasurementsTable,
      GrowthMeasurementRow,
      $$GrowthMeasurementsTableFilterComposer,
      $$GrowthMeasurementsTableOrderingComposer,
      $$GrowthMeasurementsTableAnnotationComposer,
      $$GrowthMeasurementsTableCreateCompanionBuilder,
      $$GrowthMeasurementsTableUpdateCompanionBuilder,
      (
        GrowthMeasurementRow,
        BaseReferences<
          _$AppDatabase,
          $GrowthMeasurementsTable,
          GrowthMeasurementRow
        >,
      ),
      GrowthMeasurementRow,
      PrefetchHooks Function()
    >;
typedef $$MilestoneObservationsTableCreateCompanionBuilder =
    MilestoneObservationsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String childId,
      required String milestoneCode,
      required LocalDate observedOn,
      required String status,
      Value<int> rowid,
    });
typedef $$MilestoneObservationsTableUpdateCompanionBuilder =
    MilestoneObservationsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> childId,
      Value<String> milestoneCode,
      Value<LocalDate> observedOn,
      Value<String> status,
      Value<int> rowid,
    });

class $$MilestoneObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $MilestoneObservationsTable> {
  $$MilestoneObservationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get milestoneCode => $composableBuilder(
    column: $table.milestoneCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LocalDate, LocalDate, String> get observedOn =>
      $composableBuilder(
        column: $table.observedOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MilestoneObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MilestoneObservationsTable> {
  $$MilestoneObservationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get childId => $composableBuilder(
    column: $table.childId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get milestoneCode => $composableBuilder(
    column: $table.milestoneCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observedOn => $composableBuilder(
    column: $table.observedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MilestoneObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MilestoneObservationsTable> {
  $$MilestoneObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get childId =>
      $composableBuilder(column: $table.childId, builder: (column) => column);

  GeneratedColumn<String> get milestoneCode => $composableBuilder(
    column: $table.milestoneCode,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LocalDate, String> get observedOn =>
      $composableBuilder(
        column: $table.observedOn,
        builder: (column) => column,
      );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$MilestoneObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MilestoneObservationsTable,
          MilestoneObservationRow,
          $$MilestoneObservationsTableFilterComposer,
          $$MilestoneObservationsTableOrderingComposer,
          $$MilestoneObservationsTableAnnotationComposer,
          $$MilestoneObservationsTableCreateCompanionBuilder,
          $$MilestoneObservationsTableUpdateCompanionBuilder,
          (
            MilestoneObservationRow,
            BaseReferences<
              _$AppDatabase,
              $MilestoneObservationsTable,
              MilestoneObservationRow
            >,
          ),
          MilestoneObservationRow,
          PrefetchHooks Function()
        > {
  $$MilestoneObservationsTableTableManager(
    _$AppDatabase db,
    $MilestoneObservationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MilestoneObservationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MilestoneObservationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MilestoneObservationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> childId = const Value.absent(),
                Value<String> milestoneCode = const Value.absent(),
                Value<LocalDate> observedOn = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MilestoneObservationsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                milestoneCode: milestoneCode,
                observedOn: observedOn,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String childId,
                required String milestoneCode,
                required LocalDate observedOn,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => MilestoneObservationsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                childId: childId,
                milestoneCode: milestoneCode,
                observedOn: observedOn,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MilestoneObservationsTable,
                    MilestoneObservationRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MilestoneObservationsTable,
                    MilestoneObservationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MilestoneObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MilestoneObservationsTable,
      MilestoneObservationRow,
      $$MilestoneObservationsTableFilterComposer,
      $$MilestoneObservationsTableOrderingComposer,
      $$MilestoneObservationsTableAnnotationComposer,
      $$MilestoneObservationsTableCreateCompanionBuilder,
      $$MilestoneObservationsTableUpdateCompanionBuilder,
      (
        MilestoneObservationRow,
        BaseReferences<
          _$AppDatabase,
          $MilestoneObservationsTable,
          MilestoneObservationRow
        >,
      ),
      MilestoneObservationRow,
      PrefetchHooks Function()
    >;
typedef $$EmergencyContactsTableCreateCompanionBuilder =
    EmergencyContactsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      required String label,
      required String phone,
      Value<bool> isPrimary,
      Value<int> rowid,
    });
typedef $$EmergencyContactsTableUpdateCompanionBuilder =
    EmergencyContactsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> source,
      Value<String> label,
      Value<String> phone,
      Value<bool> isPrimary,
      Value<int> rowid,
    });

class $$EmergencyContactsTableFilterComposer
    extends Composer<_$AppDatabase, $EmergencyContactsTable> {
  $$EmergencyContactsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EmergencyContactsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmergencyContactsTable> {
  $$EmergencyContactsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EmergencyContactsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmergencyContactsTable> {
  $$EmergencyContactsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);
}

class $$EmergencyContactsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmergencyContactsTable,
          EmergencyContactRow,
          $$EmergencyContactsTableFilterComposer,
          $$EmergencyContactsTableOrderingComposer,
          $$EmergencyContactsTableAnnotationComposer,
          $$EmergencyContactsTableCreateCompanionBuilder,
          $$EmergencyContactsTableUpdateCompanionBuilder,
          (
            EmergencyContactRow,
            BaseReferences<
              _$AppDatabase,
              $EmergencyContactsTable,
              EmergencyContactRow
            >,
          ),
          EmergencyContactRow,
          PrefetchHooks Function()
        > {
  $$EmergencyContactsTableTableManager(
    _$AppDatabase db,
    $EmergencyContactsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmergencyContactsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmergencyContactsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmergencyContactsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmergencyContactsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                label: label,
                phone: phone,
                isPrimary: isPrimary,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String label,
                required String phone,
                Value<bool> isPrimary = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EmergencyContactsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                label: label,
                phone: phone,
                isPrimary: isPrimary,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmergencyContactsTable, EmergencyContactRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $EmergencyContactsTable,
                    EmergencyContactRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EmergencyContactsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmergencyContactsTable,
      EmergencyContactRow,
      $$EmergencyContactsTableFilterComposer,
      $$EmergencyContactsTableOrderingComposer,
      $$EmergencyContactsTableAnnotationComposer,
      $$EmergencyContactsTableCreateCompanionBuilder,
      $$EmergencyContactsTableUpdateCompanionBuilder,
      (
        EmergencyContactRow,
        BaseReferences<
          _$AppDatabase,
          $EmergencyContactsTable,
          EmergencyContactRow
        >,
      ),
      EmergencyContactRow,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  required String action,
  required String entity,
  Value<String?> entityId,
  required DateTime at,
  Value<int> rowid,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> source,
  Value<String> action,
  Value<String> entity,
  Value<String?> entityId,
  Value<DateTime> at,
  Value<int> rowid,
});

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entity => $composableBuilder(
    column: $table.entity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entity =>
      $composableBuilder(column: $table.entity, builder: (column) => column);

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLogRow,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (
            AuditLogRow,
            BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLogRow>,
          ),
          AuditLogRow,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> entity = const Value.absent(),
                Value<String?> entityId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                action: action,
                entity: entity,
                entityId: entityId,
                at: at,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String action,
                required String entity,
                Value<String?> entityId = const Value.absent(),
                required DateTime at,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                source: source,
                action: action,
                entity: entity,
                entityId: entityId,
                at: at,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLogRow>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLogRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLogRow,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (
        AuditLogRow,
        BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLogRow>,
      ),
      AuditLogRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          SettingRow,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $AppSettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => AppSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, SettingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      SettingRow,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        SettingRow,
        BaseReferences<_$AppDatabase, $AppSettingsTable, SettingRow>,
      ),
      SettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$ConsentRecordsTableTableManager get consentRecords =>
      $$ConsentRecordsTableTableManager(_db, _db.consentRecords);
  $$PregnanciesTableTableManager get pregnancies =>
      $$PregnanciesTableTableManager(_db, _db.pregnancies);
  $$MedicalHistoriesTableTableManager get medicalHistories =>
      $$MedicalHistoriesTableTableManager(_db, _db.medicalHistories);
  $$AncVisitsTableTableManager get ancVisits =>
      $$AncVisitsTableTableManager(_db, _db.ancVisits);
  $$HealthEntriesTableTableManager get healthEntries =>
      $$HealthEntriesTableTableManager(_db, _db.healthEntries);
  $$RemindersTableTableManager get reminders =>
      $$RemindersTableTableManager(_db, _db.reminders);
  $$BirthRecordsTableTableManager get birthRecords =>
      $$BirthRecordsTableTableManager(_db, _db.birthRecords);
  $$ChildrenTableTableManager get children =>
      $$ChildrenTableTableManager(_db, _db.children);
  $$ImmunisationDosesTableTableManager get immunisationDoses =>
      $$ImmunisationDosesTableTableManager(_db, _db.immunisationDoses);
  $$GrowthMeasurementsTableTableManager get growthMeasurements =>
      $$GrowthMeasurementsTableTableManager(_db, _db.growthMeasurements);
  $$MilestoneObservationsTableTableManager get milestoneObservations =>
      $$MilestoneObservationsTableTableManager(_db, _db.milestoneObservations);
  $$EmergencyContactsTableTableManager get emergencyContacts =>
      $$EmergencyContactsTableTableManager(_db, _db.emergencyContacts);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
}
