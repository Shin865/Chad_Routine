// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('Pengguna'));
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
      'age', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _biologicalSexMeta =
      const VerificationMeta('biologicalSex');
  @override
  late final GeneratedColumn<String> biologicalSex = GeneratedColumn<String>(
      'biological_sex', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _activityLevelMeta =
      const VerificationMeta('activityLevel');
  @override
  late final GeneratedColumn<String> activityLevel = GeneratedColumn<String>(
      'activity_level', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyConditionChoiceMeta =
      const VerificationMeta('bodyConditionChoice');
  @override
  late final GeneratedColumn<String> bodyConditionChoice =
      GeneratedColumn<String>('body_condition_choice', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _goalTypeMeta =
      const VerificationMeta('goalType');
  @override
  late final GeneratedColumn<String> goalType = GeneratedColumn<String>(
      'goal_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weightKgX10Meta =
      const VerificationMeta('weightKgX10');
  @override
  late final GeneratedColumn<int> weightKgX10 = GeneratedColumn<int>(
      'weight_kg_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _heightCmX10Meta =
      const VerificationMeta('heightCmX10');
  @override
  late final GeneratedColumn<int> heightCmX10 = GeneratedColumn<int>(
      'height_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _calorieHiddenModeMeta =
      const VerificationMeta('calorieHiddenMode');
  @override
  late final GeneratedColumn<bool> calorieHiddenMode = GeneratedColumn<bool>(
      'calorie_hidden_mode', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("calorie_hidden_mode" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _allergiesJsonMeta =
      const VerificationMeta('allergiesJson');
  @override
  late final GeneratedColumn<String> allergiesJson = GeneratedColumn<String>(
      'allergies_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _medicalFlagsJsonMeta =
      const VerificationMeta('medicalFlagsJson');
  @override
  late final GeneratedColumn<String> medicalFlagsJson = GeneratedColumn<String>(
      'medical_flags_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _safetyRestrictedMeta =
      const VerificationMeta('safetyRestricted');
  @override
  late final GeneratedColumn<bool> safetyRestricted = GeneratedColumn<bool>(
      'safety_restricted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("safety_restricted" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _preferredWorkoutModeMeta =
      const VerificationMeta('preferredWorkoutMode');
  @override
  late final GeneratedColumn<String> preferredWorkoutMode =
      GeneratedColumn<String>('preferred_workout_mode', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('home'));
  static const VerificationMeta _workdayModeMeta =
      const VerificationMeta('workdayMode');
  @override
  late final GeneratedColumn<String> workdayMode = GeneratedColumn<String>(
      'workday_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('normal'));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        age,
        biologicalSex,
        activityLevel,
        bodyConditionChoice,
        goalType,
        weightKgX10,
        heightCmX10,
        calorieHiddenMode,
        allergiesJson,
        medicalFlagsJson,
        safetyRestricted,
        preferredWorkoutMode,
        workdayMode,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<UserProfile> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    }
    if (data.containsKey('age')) {
      context.handle(
          _ageMeta, age.isAcceptableOrUnknown(data['age']!, _ageMeta));
    } else if (isInserting) {
      context.missing(_ageMeta);
    }
    if (data.containsKey('biological_sex')) {
      context.handle(
          _biologicalSexMeta,
          biologicalSex.isAcceptableOrUnknown(
              data['biological_sex']!, _biologicalSexMeta));
    } else if (isInserting) {
      context.missing(_biologicalSexMeta);
    }
    if (data.containsKey('activity_level')) {
      context.handle(
          _activityLevelMeta,
          activityLevel.isAcceptableOrUnknown(
              data['activity_level']!, _activityLevelMeta));
    } else if (isInserting) {
      context.missing(_activityLevelMeta);
    }
    if (data.containsKey('body_condition_choice')) {
      context.handle(
          _bodyConditionChoiceMeta,
          bodyConditionChoice.isAcceptableOrUnknown(
              data['body_condition_choice']!, _bodyConditionChoiceMeta));
    }
    if (data.containsKey('goal_type')) {
      context.handle(_goalTypeMeta,
          goalType.isAcceptableOrUnknown(data['goal_type']!, _goalTypeMeta));
    } else if (isInserting) {
      context.missing(_goalTypeMeta);
    }
    if (data.containsKey('weight_kg_x10')) {
      context.handle(
          _weightKgX10Meta,
          weightKgX10.isAcceptableOrUnknown(
              data['weight_kg_x10']!, _weightKgX10Meta));
    }
    if (data.containsKey('height_cm_x10')) {
      context.handle(
          _heightCmX10Meta,
          heightCmX10.isAcceptableOrUnknown(
              data['height_cm_x10']!, _heightCmX10Meta));
    }
    if (data.containsKey('calorie_hidden_mode')) {
      context.handle(
          _calorieHiddenModeMeta,
          calorieHiddenMode.isAcceptableOrUnknown(
              data['calorie_hidden_mode']!, _calorieHiddenModeMeta));
    }
    if (data.containsKey('allergies_json')) {
      context.handle(
          _allergiesJsonMeta,
          allergiesJson.isAcceptableOrUnknown(
              data['allergies_json']!, _allergiesJsonMeta));
    }
    if (data.containsKey('medical_flags_json')) {
      context.handle(
          _medicalFlagsJsonMeta,
          medicalFlagsJson.isAcceptableOrUnknown(
              data['medical_flags_json']!, _medicalFlagsJsonMeta));
    }
    if (data.containsKey('safety_restricted')) {
      context.handle(
          _safetyRestrictedMeta,
          safetyRestricted.isAcceptableOrUnknown(
              data['safety_restricted']!, _safetyRestrictedMeta));
    }
    if (data.containsKey('preferred_workout_mode')) {
      context.handle(
          _preferredWorkoutModeMeta,
          preferredWorkoutMode.isAcceptableOrUnknown(
              data['preferred_workout_mode']!, _preferredWorkoutModeMeta));
    }
    if (data.containsKey('workday_mode')) {
      context.handle(
          _workdayModeMeta,
          workdayMode.isAcceptableOrUnknown(
              data['workday_mode']!, _workdayModeMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      age: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}age'])!,
      biologicalSex: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}biological_sex'])!,
      activityLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}activity_level'])!,
      bodyConditionChoice: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}body_condition_choice']),
      goalType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goal_type'])!,
      weightKgX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weight_kg_x10']),
      heightCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height_cm_x10']),
      calorieHiddenMode: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}calorie_hidden_mode'])!,
      allergiesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}allergies_json'])!,
      medicalFlagsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}medical_flags_json'])!,
      safetyRestricted: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}safety_restricted'])!,
      preferredWorkoutMode: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}preferred_workout_mode'])!,
      workdayMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workday_mode'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final int id;
  final String name;
  final int age;
  final String biologicalSex;
  final String activityLevel;
  final String? bodyConditionChoice;
  final String goalType;
  final int? weightKgX10;
  final int? heightCmX10;
  final bool calorieHiddenMode;
  final String allergiesJson;
  final String medicalFlagsJson;
  final bool safetyRestricted;
  final String preferredWorkoutMode;
  final String workdayMode;
  final DateTime updatedAt;
  const UserProfile(
      {required this.id,
      required this.name,
      required this.age,
      required this.biologicalSex,
      required this.activityLevel,
      this.bodyConditionChoice,
      required this.goalType,
      this.weightKgX10,
      this.heightCmX10,
      required this.calorieHiddenMode,
      required this.allergiesJson,
      required this.medicalFlagsJson,
      required this.safetyRestricted,
      required this.preferredWorkoutMode,
      required this.workdayMode,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['age'] = Variable<int>(age);
    map['biological_sex'] = Variable<String>(biologicalSex);
    map['activity_level'] = Variable<String>(activityLevel);
    if (!nullToAbsent || bodyConditionChoice != null) {
      map['body_condition_choice'] = Variable<String>(bodyConditionChoice);
    }
    map['goal_type'] = Variable<String>(goalType);
    if (!nullToAbsent || weightKgX10 != null) {
      map['weight_kg_x10'] = Variable<int>(weightKgX10);
    }
    if (!nullToAbsent || heightCmX10 != null) {
      map['height_cm_x10'] = Variable<int>(heightCmX10);
    }
    map['calorie_hidden_mode'] = Variable<bool>(calorieHiddenMode);
    map['allergies_json'] = Variable<String>(allergiesJson);
    map['medical_flags_json'] = Variable<String>(medicalFlagsJson);
    map['safety_restricted'] = Variable<bool>(safetyRestricted);
    map['preferred_workout_mode'] = Variable<String>(preferredWorkoutMode);
    map['workday_mode'] = Variable<String>(workdayMode);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      name: Value(name),
      age: Value(age),
      biologicalSex: Value(biologicalSex),
      activityLevel: Value(activityLevel),
      bodyConditionChoice: bodyConditionChoice == null && nullToAbsent
          ? const Value.absent()
          : Value(bodyConditionChoice),
      goalType: Value(goalType),
      weightKgX10: weightKgX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKgX10),
      heightCmX10: heightCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCmX10),
      calorieHiddenMode: Value(calorieHiddenMode),
      allergiesJson: Value(allergiesJson),
      medicalFlagsJson: Value(medicalFlagsJson),
      safetyRestricted: Value(safetyRestricted),
      preferredWorkoutMode: Value(preferredWorkoutMode),
      workdayMode: Value(workdayMode),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      age: serializer.fromJson<int>(json['age']),
      biologicalSex: serializer.fromJson<String>(json['biologicalSex']),
      activityLevel: serializer.fromJson<String>(json['activityLevel']),
      bodyConditionChoice:
          serializer.fromJson<String?>(json['bodyConditionChoice']),
      goalType: serializer.fromJson<String>(json['goalType']),
      weightKgX10: serializer.fromJson<int?>(json['weightKgX10']),
      heightCmX10: serializer.fromJson<int?>(json['heightCmX10']),
      calorieHiddenMode: serializer.fromJson<bool>(json['calorieHiddenMode']),
      allergiesJson: serializer.fromJson<String>(json['allergiesJson']),
      medicalFlagsJson: serializer.fromJson<String>(json['medicalFlagsJson']),
      safetyRestricted: serializer.fromJson<bool>(json['safetyRestricted']),
      preferredWorkoutMode:
          serializer.fromJson<String>(json['preferredWorkoutMode']),
      workdayMode: serializer.fromJson<String>(json['workdayMode']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'age': serializer.toJson<int>(age),
      'biologicalSex': serializer.toJson<String>(biologicalSex),
      'activityLevel': serializer.toJson<String>(activityLevel),
      'bodyConditionChoice': serializer.toJson<String?>(bodyConditionChoice),
      'goalType': serializer.toJson<String>(goalType),
      'weightKgX10': serializer.toJson<int?>(weightKgX10),
      'heightCmX10': serializer.toJson<int?>(heightCmX10),
      'calorieHiddenMode': serializer.toJson<bool>(calorieHiddenMode),
      'allergiesJson': serializer.toJson<String>(allergiesJson),
      'medicalFlagsJson': serializer.toJson<String>(medicalFlagsJson),
      'safetyRestricted': serializer.toJson<bool>(safetyRestricted),
      'preferredWorkoutMode': serializer.toJson<String>(preferredWorkoutMode),
      'workdayMode': serializer.toJson<String>(workdayMode),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith(
          {int? id,
          String? name,
          int? age,
          String? biologicalSex,
          String? activityLevel,
          Value<String?> bodyConditionChoice = const Value.absent(),
          String? goalType,
          Value<int?> weightKgX10 = const Value.absent(),
          Value<int?> heightCmX10 = const Value.absent(),
          bool? calorieHiddenMode,
          String? allergiesJson,
          String? medicalFlagsJson,
          bool? safetyRestricted,
          String? preferredWorkoutMode,
          String? workdayMode,
          DateTime? updatedAt}) =>
      UserProfile(
        id: id ?? this.id,
        name: name ?? this.name,
        age: age ?? this.age,
        biologicalSex: biologicalSex ?? this.biologicalSex,
        activityLevel: activityLevel ?? this.activityLevel,
        bodyConditionChoice: bodyConditionChoice.present
            ? bodyConditionChoice.value
            : this.bodyConditionChoice,
        goalType: goalType ?? this.goalType,
        weightKgX10: weightKgX10.present ? weightKgX10.value : this.weightKgX10,
        heightCmX10: heightCmX10.present ? heightCmX10.value : this.heightCmX10,
        calorieHiddenMode: calorieHiddenMode ?? this.calorieHiddenMode,
        allergiesJson: allergiesJson ?? this.allergiesJson,
        medicalFlagsJson: medicalFlagsJson ?? this.medicalFlagsJson,
        safetyRestricted: safetyRestricted ?? this.safetyRestricted,
        preferredWorkoutMode: preferredWorkoutMode ?? this.preferredWorkoutMode,
        workdayMode: workdayMode ?? this.workdayMode,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      age: data.age.present ? data.age.value : this.age,
      biologicalSex: data.biologicalSex.present
          ? data.biologicalSex.value
          : this.biologicalSex,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      bodyConditionChoice: data.bodyConditionChoice.present
          ? data.bodyConditionChoice.value
          : this.bodyConditionChoice,
      goalType: data.goalType.present ? data.goalType.value : this.goalType,
      weightKgX10:
          data.weightKgX10.present ? data.weightKgX10.value : this.weightKgX10,
      heightCmX10:
          data.heightCmX10.present ? data.heightCmX10.value : this.heightCmX10,
      calorieHiddenMode: data.calorieHiddenMode.present
          ? data.calorieHiddenMode.value
          : this.calorieHiddenMode,
      allergiesJson: data.allergiesJson.present
          ? data.allergiesJson.value
          : this.allergiesJson,
      medicalFlagsJson: data.medicalFlagsJson.present
          ? data.medicalFlagsJson.value
          : this.medicalFlagsJson,
      safetyRestricted: data.safetyRestricted.present
          ? data.safetyRestricted.value
          : this.safetyRestricted,
      preferredWorkoutMode: data.preferredWorkoutMode.present
          ? data.preferredWorkoutMode.value
          : this.preferredWorkoutMode,
      workdayMode:
          data.workdayMode.present ? data.workdayMode.value : this.workdayMode,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('bodyConditionChoice: $bodyConditionChoice, ')
          ..write('goalType: $goalType, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('heightCmX10: $heightCmX10, ')
          ..write('calorieHiddenMode: $calorieHiddenMode, ')
          ..write('allergiesJson: $allergiesJson, ')
          ..write('medicalFlagsJson: $medicalFlagsJson, ')
          ..write('safetyRestricted: $safetyRestricted, ')
          ..write('preferredWorkoutMode: $preferredWorkoutMode, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      age,
      biologicalSex,
      activityLevel,
      bodyConditionChoice,
      goalType,
      weightKgX10,
      heightCmX10,
      calorieHiddenMode,
      allergiesJson,
      medicalFlagsJson,
      safetyRestricted,
      preferredWorkoutMode,
      workdayMode,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.id == this.id &&
          other.name == this.name &&
          other.age == this.age &&
          other.biologicalSex == this.biologicalSex &&
          other.activityLevel == this.activityLevel &&
          other.bodyConditionChoice == this.bodyConditionChoice &&
          other.goalType == this.goalType &&
          other.weightKgX10 == this.weightKgX10 &&
          other.heightCmX10 == this.heightCmX10 &&
          other.calorieHiddenMode == this.calorieHiddenMode &&
          other.allergiesJson == this.allergiesJson &&
          other.medicalFlagsJson == this.medicalFlagsJson &&
          other.safetyRestricted == this.safetyRestricted &&
          other.preferredWorkoutMode == this.preferredWorkoutMode &&
          other.workdayMode == this.workdayMode &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> age;
  final Value<String> biologicalSex;
  final Value<String> activityLevel;
  final Value<String?> bodyConditionChoice;
  final Value<String> goalType;
  final Value<int?> weightKgX10;
  final Value<int?> heightCmX10;
  final Value<bool> calorieHiddenMode;
  final Value<String> allergiesJson;
  final Value<String> medicalFlagsJson;
  final Value<bool> safetyRestricted;
  final Value<String> preferredWorkoutMode;
  final Value<String> workdayMode;
  final Value<DateTime> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.biologicalSex = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.bodyConditionChoice = const Value.absent(),
    this.goalType = const Value.absent(),
    this.weightKgX10 = const Value.absent(),
    this.heightCmX10 = const Value.absent(),
    this.calorieHiddenMode = const Value.absent(),
    this.allergiesJson = const Value.absent(),
    this.medicalFlagsJson = const Value.absent(),
    this.safetyRestricted = const Value.absent(),
    this.preferredWorkoutMode = const Value.absent(),
    this.workdayMode = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    required int age,
    required String biologicalSex,
    required String activityLevel,
    this.bodyConditionChoice = const Value.absent(),
    required String goalType,
    this.weightKgX10 = const Value.absent(),
    this.heightCmX10 = const Value.absent(),
    this.calorieHiddenMode = const Value.absent(),
    this.allergiesJson = const Value.absent(),
    this.medicalFlagsJson = const Value.absent(),
    this.safetyRestricted = const Value.absent(),
    this.preferredWorkoutMode = const Value.absent(),
    this.workdayMode = const Value.absent(),
    this.updatedAt = const Value.absent(),
  })  : age = Value(age),
        biologicalSex = Value(biologicalSex),
        activityLevel = Value(activityLevel),
        goalType = Value(goalType);
  static Insertable<UserProfile> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? age,
    Expression<String>? biologicalSex,
    Expression<String>? activityLevel,
    Expression<String>? bodyConditionChoice,
    Expression<String>? goalType,
    Expression<int>? weightKgX10,
    Expression<int>? heightCmX10,
    Expression<bool>? calorieHiddenMode,
    Expression<String>? allergiesJson,
    Expression<String>? medicalFlagsJson,
    Expression<bool>? safetyRestricted,
    Expression<String>? preferredWorkoutMode,
    Expression<String>? workdayMode,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (age != null) 'age': age,
      if (biologicalSex != null) 'biological_sex': biologicalSex,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (bodyConditionChoice != null)
        'body_condition_choice': bodyConditionChoice,
      if (goalType != null) 'goal_type': goalType,
      if (weightKgX10 != null) 'weight_kg_x10': weightKgX10,
      if (heightCmX10 != null) 'height_cm_x10': heightCmX10,
      if (calorieHiddenMode != null) 'calorie_hidden_mode': calorieHiddenMode,
      if (allergiesJson != null) 'allergies_json': allergiesJson,
      if (medicalFlagsJson != null) 'medical_flags_json': medicalFlagsJson,
      if (safetyRestricted != null) 'safety_restricted': safetyRestricted,
      if (preferredWorkoutMode != null)
        'preferred_workout_mode': preferredWorkoutMode,
      if (workdayMode != null) 'workday_mode': workdayMode,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? age,
      Value<String>? biologicalSex,
      Value<String>? activityLevel,
      Value<String?>? bodyConditionChoice,
      Value<String>? goalType,
      Value<int?>? weightKgX10,
      Value<int?>? heightCmX10,
      Value<bool>? calorieHiddenMode,
      Value<String>? allergiesJson,
      Value<String>? medicalFlagsJson,
      Value<bool>? safetyRestricted,
      Value<String>? preferredWorkoutMode,
      Value<String>? workdayMode,
      Value<DateTime>? updatedAt}) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      biologicalSex: biologicalSex ?? this.biologicalSex,
      activityLevel: activityLevel ?? this.activityLevel,
      bodyConditionChoice: bodyConditionChoice ?? this.bodyConditionChoice,
      goalType: goalType ?? this.goalType,
      weightKgX10: weightKgX10 ?? this.weightKgX10,
      heightCmX10: heightCmX10 ?? this.heightCmX10,
      calorieHiddenMode: calorieHiddenMode ?? this.calorieHiddenMode,
      allergiesJson: allergiesJson ?? this.allergiesJson,
      medicalFlagsJson: medicalFlagsJson ?? this.medicalFlagsJson,
      safetyRestricted: safetyRestricted ?? this.safetyRestricted,
      preferredWorkoutMode: preferredWorkoutMode ?? this.preferredWorkoutMode,
      workdayMode: workdayMode ?? this.workdayMode,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (biologicalSex.present) {
      map['biological_sex'] = Variable<String>(biologicalSex.value);
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(activityLevel.value);
    }
    if (bodyConditionChoice.present) {
      map['body_condition_choice'] =
          Variable<String>(bodyConditionChoice.value);
    }
    if (goalType.present) {
      map['goal_type'] = Variable<String>(goalType.value);
    }
    if (weightKgX10.present) {
      map['weight_kg_x10'] = Variable<int>(weightKgX10.value);
    }
    if (heightCmX10.present) {
      map['height_cm_x10'] = Variable<int>(heightCmX10.value);
    }
    if (calorieHiddenMode.present) {
      map['calorie_hidden_mode'] = Variable<bool>(calorieHiddenMode.value);
    }
    if (allergiesJson.present) {
      map['allergies_json'] = Variable<String>(allergiesJson.value);
    }
    if (medicalFlagsJson.present) {
      map['medical_flags_json'] = Variable<String>(medicalFlagsJson.value);
    }
    if (safetyRestricted.present) {
      map['safety_restricted'] = Variable<bool>(safetyRestricted.value);
    }
    if (preferredWorkoutMode.present) {
      map['preferred_workout_mode'] =
          Variable<String>(preferredWorkoutMode.value);
    }
    if (workdayMode.present) {
      map['workday_mode'] = Variable<String>(workdayMode.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('biologicalSex: $biologicalSex, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('bodyConditionChoice: $bodyConditionChoice, ')
          ..write('goalType: $goalType, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('heightCmX10: $heightCmX10, ')
          ..write('calorieHiddenMode: $calorieHiddenMode, ')
          ..write('allergiesJson: $allergiesJson, ')
          ..write('medicalFlagsJson: $medicalFlagsJson, ')
          ..write('safetyRestricted: $safetyRestricted, ')
          ..write('preferredWorkoutMode: $preferredWorkoutMode, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $NutritionTargetsTable extends NutritionTargets
    with TableInfo<$NutritionTargetsTable, NutritionTarget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionTargetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<int> profileId = GeneratedColumn<int>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES user_profiles (id)'));
  static const VerificationMeta _targetKcalMeta =
      const VerificationMeta('targetKcal');
  @override
  late final GeneratedColumn<int> targetKcal = GeneratedColumn<int>(
      'target_kcal', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _proteinGMeta =
      const VerificationMeta('proteinG');
  @override
  late final GeneratedColumn<int> proteinG = GeneratedColumn<int>(
      'protein_g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _carbsGMeta = const VerificationMeta('carbsG');
  @override
  late final GeneratedColumn<int> carbsG = GeneratedColumn<int>(
      'carbs_g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<int> fatG = GeneratedColumn<int>(
      'fat_g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fiberGMeta = const VerificationMeta('fiberG');
  @override
  late final GeneratedColumn<int> fiberG = GeneratedColumn<int>(
      'fiber_g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _hydrationMlMeta =
      const VerificationMeta('hydrationMl');
  @override
  late final GeneratedColumn<int> hydrationMl = GeneratedColumn<int>(
      'hydration_ml', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _bmrKcalMeta =
      const VerificationMeta('bmrKcal');
  @override
  late final GeneratedColumn<int> bmrKcal = GeneratedColumn<int>(
      'bmr_kcal', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _tdeeKcalMeta =
      const VerificationMeta('tdeeKcal');
  @override
  late final GeneratedColumn<int> tdeeKcal = GeneratedColumn<int>(
      'tdee_kcal', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _formulaVersionMeta =
      const VerificationMeta('formulaVersion');
  @override
  late final GeneratedColumn<String> formulaVersion = GeneratedColumn<String>(
      'formula_version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceNoteMeta =
      const VerificationMeta('sourceNote');
  @override
  late final GeneratedColumn<String> sourceNote = GeneratedColumn<String>(
      'source_note', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isPortionOnlyModeMeta =
      const VerificationMeta('isPortionOnlyMode');
  @override
  late final GeneratedColumn<bool> isPortionOnlyMode = GeneratedColumn<bool>(
      'is_portion_only_mode', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_portion_only_mode" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _targetSourceMeta =
      const VerificationMeta('targetSource');
  @override
  late final GeneratedColumn<String> targetSource = GeneratedColumn<String>(
      'target_source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('auto'));
  static const VerificationMeta _effectiveDateKeyMeta =
      const VerificationMeta('effectiveDateKey');
  @override
  late final GeneratedColumn<String> effectiveDateKey = GeneratedColumn<String>(
      'effective_date_key', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _scopeMeta = const VerificationMeta('scope');
  @override
  late final GeneratedColumn<String> scope = GeneratedColumn<String>(
      'scope', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('ongoing'));
  static const VerificationMeta _carbsAutoFromRemainderMeta =
      const VerificationMeta('carbsAutoFromRemainder');
  @override
  late final GeneratedColumn<bool> carbsAutoFromRemainder =
      GeneratedColumn<bool>('carbs_auto_from_remainder', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'CHECK ("carbs_auto_from_remainder" IN (0, 1))'),
          defaultValue: const Constant(false));
  static const VerificationMeta _fatAutoFromRemainderMeta =
      const VerificationMeta('fatAutoFromRemainder');
  @override
  late final GeneratedColumn<bool> fatAutoFromRemainder = GeneratedColumn<bool>(
      'fat_auto_from_remainder', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("fat_auto_from_remainder" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        profileId,
        targetKcal,
        proteinG,
        carbsG,
        fatG,
        fiberG,
        hydrationMl,
        bmrKcal,
        tdeeKcal,
        formulaVersion,
        sourceNote,
        isPortionOnlyMode,
        targetSource,
        effectiveDateKey,
        scope,
        carbsAutoFromRemainder,
        fatAutoFromRemainder,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_targets';
  @override
  VerificationContext validateIntegrity(Insertable<NutritionTarget> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('target_kcal')) {
      context.handle(
          _targetKcalMeta,
          targetKcal.isAcceptableOrUnknown(
              data['target_kcal']!, _targetKcalMeta));
    }
    if (data.containsKey('protein_g')) {
      context.handle(_proteinGMeta,
          proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta));
    }
    if (data.containsKey('carbs_g')) {
      context.handle(_carbsGMeta,
          carbsG.isAcceptableOrUnknown(data['carbs_g']!, _carbsGMeta));
    }
    if (data.containsKey('fat_g')) {
      context.handle(
          _fatGMeta, fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta));
    }
    if (data.containsKey('fiber_g')) {
      context.handle(_fiberGMeta,
          fiberG.isAcceptableOrUnknown(data['fiber_g']!, _fiberGMeta));
    }
    if (data.containsKey('hydration_ml')) {
      context.handle(
          _hydrationMlMeta,
          hydrationMl.isAcceptableOrUnknown(
              data['hydration_ml']!, _hydrationMlMeta));
    } else if (isInserting) {
      context.missing(_hydrationMlMeta);
    }
    if (data.containsKey('bmr_kcal')) {
      context.handle(_bmrKcalMeta,
          bmrKcal.isAcceptableOrUnknown(data['bmr_kcal']!, _bmrKcalMeta));
    }
    if (data.containsKey('tdee_kcal')) {
      context.handle(_tdeeKcalMeta,
          tdeeKcal.isAcceptableOrUnknown(data['tdee_kcal']!, _tdeeKcalMeta));
    }
    if (data.containsKey('formula_version')) {
      context.handle(
          _formulaVersionMeta,
          formulaVersion.isAcceptableOrUnknown(
              data['formula_version']!, _formulaVersionMeta));
    } else if (isInserting) {
      context.missing(_formulaVersionMeta);
    }
    if (data.containsKey('source_note')) {
      context.handle(
          _sourceNoteMeta,
          sourceNote.isAcceptableOrUnknown(
              data['source_note']!, _sourceNoteMeta));
    } else if (isInserting) {
      context.missing(_sourceNoteMeta);
    }
    if (data.containsKey('is_portion_only_mode')) {
      context.handle(
          _isPortionOnlyModeMeta,
          isPortionOnlyMode.isAcceptableOrUnknown(
              data['is_portion_only_mode']!, _isPortionOnlyModeMeta));
    }
    if (data.containsKey('target_source')) {
      context.handle(
          _targetSourceMeta,
          targetSource.isAcceptableOrUnknown(
              data['target_source']!, _targetSourceMeta));
    }
    if (data.containsKey('effective_date_key')) {
      context.handle(
          _effectiveDateKeyMeta,
          effectiveDateKey.isAcceptableOrUnknown(
              data['effective_date_key']!, _effectiveDateKeyMeta));
    }
    if (data.containsKey('scope')) {
      context.handle(
          _scopeMeta, scope.isAcceptableOrUnknown(data['scope']!, _scopeMeta));
    }
    if (data.containsKey('carbs_auto_from_remainder')) {
      context.handle(
          _carbsAutoFromRemainderMeta,
          carbsAutoFromRemainder.isAcceptableOrUnknown(
              data['carbs_auto_from_remainder']!, _carbsAutoFromRemainderMeta));
    }
    if (data.containsKey('fat_auto_from_remainder')) {
      context.handle(
          _fatAutoFromRemainderMeta,
          fatAutoFromRemainder.isAcceptableOrUnknown(
              data['fat_auto_from_remainder']!, _fatAutoFromRemainderMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  NutritionTarget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionTarget(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}profile_id'])!,
      targetKcal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_kcal']),
      proteinG: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}protein_g']),
      carbsG: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}carbs_g']),
      fatG: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fat_g']),
      fiberG: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fiber_g']),
      hydrationMl: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}hydration_ml'])!,
      bmrKcal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}bmr_kcal']),
      tdeeKcal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tdee_kcal']),
      formulaVersion: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}formula_version'])!,
      sourceNote: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_note'])!,
      isPortionOnlyMode: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_portion_only_mode'])!,
      targetSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_source'])!,
      effectiveDateKey: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}effective_date_key']),
      scope: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scope'])!,
      carbsAutoFromRemainder: attachedDatabase.typeMapping.read(
          DriftSqlType.bool,
          data['${effectivePrefix}carbs_auto_from_remainder'])!,
      fatAutoFromRemainder: attachedDatabase.typeMapping.read(DriftSqlType.bool,
          data['${effectivePrefix}fat_auto_from_remainder'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $NutritionTargetsTable createAlias(String alias) {
    return $NutritionTargetsTable(attachedDatabase, alias);
  }
}

class NutritionTarget extends DataClass implements Insertable<NutritionTarget> {
  final int id;
  final int profileId;
  final int? targetKcal;
  final int? proteinG;
  final int? carbsG;
  final int? fatG;
  final int? fiberG;
  final int hydrationMl;
  final int? bmrKcal;
  final int? tdeeKcal;
  final String formulaVersion;
  final String sourceNote;
  final bool isPortionOnlyMode;
  final String targetSource;
  final String? effectiveDateKey;
  final String scope;
  final bool carbsAutoFromRemainder;
  final bool fatAutoFromRemainder;
  final DateTime createdAt;
  const NutritionTarget(
      {required this.id,
      required this.profileId,
      this.targetKcal,
      this.proteinG,
      this.carbsG,
      this.fatG,
      this.fiberG,
      required this.hydrationMl,
      this.bmrKcal,
      this.tdeeKcal,
      required this.formulaVersion,
      required this.sourceNote,
      required this.isPortionOnlyMode,
      required this.targetSource,
      this.effectiveDateKey,
      required this.scope,
      required this.carbsAutoFromRemainder,
      required this.fatAutoFromRemainder,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['profile_id'] = Variable<int>(profileId);
    if (!nullToAbsent || targetKcal != null) {
      map['target_kcal'] = Variable<int>(targetKcal);
    }
    if (!nullToAbsent || proteinG != null) {
      map['protein_g'] = Variable<int>(proteinG);
    }
    if (!nullToAbsent || carbsG != null) {
      map['carbs_g'] = Variable<int>(carbsG);
    }
    if (!nullToAbsent || fatG != null) {
      map['fat_g'] = Variable<int>(fatG);
    }
    if (!nullToAbsent || fiberG != null) {
      map['fiber_g'] = Variable<int>(fiberG);
    }
    map['hydration_ml'] = Variable<int>(hydrationMl);
    if (!nullToAbsent || bmrKcal != null) {
      map['bmr_kcal'] = Variable<int>(bmrKcal);
    }
    if (!nullToAbsent || tdeeKcal != null) {
      map['tdee_kcal'] = Variable<int>(tdeeKcal);
    }
    map['formula_version'] = Variable<String>(formulaVersion);
    map['source_note'] = Variable<String>(sourceNote);
    map['is_portion_only_mode'] = Variable<bool>(isPortionOnlyMode);
    map['target_source'] = Variable<String>(targetSource);
    if (!nullToAbsent || effectiveDateKey != null) {
      map['effective_date_key'] = Variable<String>(effectiveDateKey);
    }
    map['scope'] = Variable<String>(scope);
    map['carbs_auto_from_remainder'] = Variable<bool>(carbsAutoFromRemainder);
    map['fat_auto_from_remainder'] = Variable<bool>(fatAutoFromRemainder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  NutritionTargetsCompanion toCompanion(bool nullToAbsent) {
    return NutritionTargetsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      targetKcal: targetKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(targetKcal),
      proteinG: proteinG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinG),
      carbsG:
          carbsG == null && nullToAbsent ? const Value.absent() : Value(carbsG),
      fatG: fatG == null && nullToAbsent ? const Value.absent() : Value(fatG),
      fiberG:
          fiberG == null && nullToAbsent ? const Value.absent() : Value(fiberG),
      hydrationMl: Value(hydrationMl),
      bmrKcal: bmrKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(bmrKcal),
      tdeeKcal: tdeeKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(tdeeKcal),
      formulaVersion: Value(formulaVersion),
      sourceNote: Value(sourceNote),
      isPortionOnlyMode: Value(isPortionOnlyMode),
      targetSource: Value(targetSource),
      effectiveDateKey: effectiveDateKey == null && nullToAbsent
          ? const Value.absent()
          : Value(effectiveDateKey),
      scope: Value(scope),
      carbsAutoFromRemainder: Value(carbsAutoFromRemainder),
      fatAutoFromRemainder: Value(fatAutoFromRemainder),
      createdAt: Value(createdAt),
    );
  }

  factory NutritionTarget.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionTarget(
      id: serializer.fromJson<int>(json['id']),
      profileId: serializer.fromJson<int>(json['profileId']),
      targetKcal: serializer.fromJson<int?>(json['targetKcal']),
      proteinG: serializer.fromJson<int?>(json['proteinG']),
      carbsG: serializer.fromJson<int?>(json['carbsG']),
      fatG: serializer.fromJson<int?>(json['fatG']),
      fiberG: serializer.fromJson<int?>(json['fiberG']),
      hydrationMl: serializer.fromJson<int>(json['hydrationMl']),
      bmrKcal: serializer.fromJson<int?>(json['bmrKcal']),
      tdeeKcal: serializer.fromJson<int?>(json['tdeeKcal']),
      formulaVersion: serializer.fromJson<String>(json['formulaVersion']),
      sourceNote: serializer.fromJson<String>(json['sourceNote']),
      isPortionOnlyMode: serializer.fromJson<bool>(json['isPortionOnlyMode']),
      targetSource: serializer.fromJson<String>(json['targetSource']),
      effectiveDateKey: serializer.fromJson<String?>(json['effectiveDateKey']),
      scope: serializer.fromJson<String>(json['scope']),
      carbsAutoFromRemainder:
          serializer.fromJson<bool>(json['carbsAutoFromRemainder']),
      fatAutoFromRemainder:
          serializer.fromJson<bool>(json['fatAutoFromRemainder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'profileId': serializer.toJson<int>(profileId),
      'targetKcal': serializer.toJson<int?>(targetKcal),
      'proteinG': serializer.toJson<int?>(proteinG),
      'carbsG': serializer.toJson<int?>(carbsG),
      'fatG': serializer.toJson<int?>(fatG),
      'fiberG': serializer.toJson<int?>(fiberG),
      'hydrationMl': serializer.toJson<int>(hydrationMl),
      'bmrKcal': serializer.toJson<int?>(bmrKcal),
      'tdeeKcal': serializer.toJson<int?>(tdeeKcal),
      'formulaVersion': serializer.toJson<String>(formulaVersion),
      'sourceNote': serializer.toJson<String>(sourceNote),
      'isPortionOnlyMode': serializer.toJson<bool>(isPortionOnlyMode),
      'targetSource': serializer.toJson<String>(targetSource),
      'effectiveDateKey': serializer.toJson<String?>(effectiveDateKey),
      'scope': serializer.toJson<String>(scope),
      'carbsAutoFromRemainder': serializer.toJson<bool>(carbsAutoFromRemainder),
      'fatAutoFromRemainder': serializer.toJson<bool>(fatAutoFromRemainder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  NutritionTarget copyWith(
          {int? id,
          int? profileId,
          Value<int?> targetKcal = const Value.absent(),
          Value<int?> proteinG = const Value.absent(),
          Value<int?> carbsG = const Value.absent(),
          Value<int?> fatG = const Value.absent(),
          Value<int?> fiberG = const Value.absent(),
          int? hydrationMl,
          Value<int?> bmrKcal = const Value.absent(),
          Value<int?> tdeeKcal = const Value.absent(),
          String? formulaVersion,
          String? sourceNote,
          bool? isPortionOnlyMode,
          String? targetSource,
          Value<String?> effectiveDateKey = const Value.absent(),
          String? scope,
          bool? carbsAutoFromRemainder,
          bool? fatAutoFromRemainder,
          DateTime? createdAt}) =>
      NutritionTarget(
        id: id ?? this.id,
        profileId: profileId ?? this.profileId,
        targetKcal: targetKcal.present ? targetKcal.value : this.targetKcal,
        proteinG: proteinG.present ? proteinG.value : this.proteinG,
        carbsG: carbsG.present ? carbsG.value : this.carbsG,
        fatG: fatG.present ? fatG.value : this.fatG,
        fiberG: fiberG.present ? fiberG.value : this.fiberG,
        hydrationMl: hydrationMl ?? this.hydrationMl,
        bmrKcal: bmrKcal.present ? bmrKcal.value : this.bmrKcal,
        tdeeKcal: tdeeKcal.present ? tdeeKcal.value : this.tdeeKcal,
        formulaVersion: formulaVersion ?? this.formulaVersion,
        sourceNote: sourceNote ?? this.sourceNote,
        isPortionOnlyMode: isPortionOnlyMode ?? this.isPortionOnlyMode,
        targetSource: targetSource ?? this.targetSource,
        effectiveDateKey: effectiveDateKey.present
            ? effectiveDateKey.value
            : this.effectiveDateKey,
        scope: scope ?? this.scope,
        carbsAutoFromRemainder:
            carbsAutoFromRemainder ?? this.carbsAutoFromRemainder,
        fatAutoFromRemainder: fatAutoFromRemainder ?? this.fatAutoFromRemainder,
        createdAt: createdAt ?? this.createdAt,
      );
  NutritionTarget copyWithCompanion(NutritionTargetsCompanion data) {
    return NutritionTarget(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      targetKcal:
          data.targetKcal.present ? data.targetKcal.value : this.targetKcal,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      carbsG: data.carbsG.present ? data.carbsG.value : this.carbsG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      fiberG: data.fiberG.present ? data.fiberG.value : this.fiberG,
      hydrationMl:
          data.hydrationMl.present ? data.hydrationMl.value : this.hydrationMl,
      bmrKcal: data.bmrKcal.present ? data.bmrKcal.value : this.bmrKcal,
      tdeeKcal: data.tdeeKcal.present ? data.tdeeKcal.value : this.tdeeKcal,
      formulaVersion: data.formulaVersion.present
          ? data.formulaVersion.value
          : this.formulaVersion,
      sourceNote:
          data.sourceNote.present ? data.sourceNote.value : this.sourceNote,
      isPortionOnlyMode: data.isPortionOnlyMode.present
          ? data.isPortionOnlyMode.value
          : this.isPortionOnlyMode,
      targetSource: data.targetSource.present
          ? data.targetSource.value
          : this.targetSource,
      effectiveDateKey: data.effectiveDateKey.present
          ? data.effectiveDateKey.value
          : this.effectiveDateKey,
      scope: data.scope.present ? data.scope.value : this.scope,
      carbsAutoFromRemainder: data.carbsAutoFromRemainder.present
          ? data.carbsAutoFromRemainder.value
          : this.carbsAutoFromRemainder,
      fatAutoFromRemainder: data.fatAutoFromRemainder.present
          ? data.fatAutoFromRemainder.value
          : this.fatAutoFromRemainder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionTarget(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('targetKcal: $targetKcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('hydrationMl: $hydrationMl, ')
          ..write('bmrKcal: $bmrKcal, ')
          ..write('tdeeKcal: $tdeeKcal, ')
          ..write('formulaVersion: $formulaVersion, ')
          ..write('sourceNote: $sourceNote, ')
          ..write('isPortionOnlyMode: $isPortionOnlyMode, ')
          ..write('targetSource: $targetSource, ')
          ..write('effectiveDateKey: $effectiveDateKey, ')
          ..write('scope: $scope, ')
          ..write('carbsAutoFromRemainder: $carbsAutoFromRemainder, ')
          ..write('fatAutoFromRemainder: $fatAutoFromRemainder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      profileId,
      targetKcal,
      proteinG,
      carbsG,
      fatG,
      fiberG,
      hydrationMl,
      bmrKcal,
      tdeeKcal,
      formulaVersion,
      sourceNote,
      isPortionOnlyMode,
      targetSource,
      effectiveDateKey,
      scope,
      carbsAutoFromRemainder,
      fatAutoFromRemainder,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionTarget &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.targetKcal == this.targetKcal &&
          other.proteinG == this.proteinG &&
          other.carbsG == this.carbsG &&
          other.fatG == this.fatG &&
          other.fiberG == this.fiberG &&
          other.hydrationMl == this.hydrationMl &&
          other.bmrKcal == this.bmrKcal &&
          other.tdeeKcal == this.tdeeKcal &&
          other.formulaVersion == this.formulaVersion &&
          other.sourceNote == this.sourceNote &&
          other.isPortionOnlyMode == this.isPortionOnlyMode &&
          other.targetSource == this.targetSource &&
          other.effectiveDateKey == this.effectiveDateKey &&
          other.scope == this.scope &&
          other.carbsAutoFromRemainder == this.carbsAutoFromRemainder &&
          other.fatAutoFromRemainder == this.fatAutoFromRemainder &&
          other.createdAt == this.createdAt);
}

class NutritionTargetsCompanion extends UpdateCompanion<NutritionTarget> {
  final Value<int> id;
  final Value<int> profileId;
  final Value<int?> targetKcal;
  final Value<int?> proteinG;
  final Value<int?> carbsG;
  final Value<int?> fatG;
  final Value<int?> fiberG;
  final Value<int> hydrationMl;
  final Value<int?> bmrKcal;
  final Value<int?> tdeeKcal;
  final Value<String> formulaVersion;
  final Value<String> sourceNote;
  final Value<bool> isPortionOnlyMode;
  final Value<String> targetSource;
  final Value<String?> effectiveDateKey;
  final Value<String> scope;
  final Value<bool> carbsAutoFromRemainder;
  final Value<bool> fatAutoFromRemainder;
  final Value<DateTime> createdAt;
  const NutritionTargetsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.targetKcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.fiberG = const Value.absent(),
    this.hydrationMl = const Value.absent(),
    this.bmrKcal = const Value.absent(),
    this.tdeeKcal = const Value.absent(),
    this.formulaVersion = const Value.absent(),
    this.sourceNote = const Value.absent(),
    this.isPortionOnlyMode = const Value.absent(),
    this.targetSource = const Value.absent(),
    this.effectiveDateKey = const Value.absent(),
    this.scope = const Value.absent(),
    this.carbsAutoFromRemainder = const Value.absent(),
    this.fatAutoFromRemainder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  NutritionTargetsCompanion.insert({
    this.id = const Value.absent(),
    required int profileId,
    this.targetKcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.fiberG = const Value.absent(),
    required int hydrationMl,
    this.bmrKcal = const Value.absent(),
    this.tdeeKcal = const Value.absent(),
    required String formulaVersion,
    required String sourceNote,
    this.isPortionOnlyMode = const Value.absent(),
    this.targetSource = const Value.absent(),
    this.effectiveDateKey = const Value.absent(),
    this.scope = const Value.absent(),
    this.carbsAutoFromRemainder = const Value.absent(),
    this.fatAutoFromRemainder = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : profileId = Value(profileId),
        hydrationMl = Value(hydrationMl),
        formulaVersion = Value(formulaVersion),
        sourceNote = Value(sourceNote);
  static Insertable<NutritionTarget> custom({
    Expression<int>? id,
    Expression<int>? profileId,
    Expression<int>? targetKcal,
    Expression<int>? proteinG,
    Expression<int>? carbsG,
    Expression<int>? fatG,
    Expression<int>? fiberG,
    Expression<int>? hydrationMl,
    Expression<int>? bmrKcal,
    Expression<int>? tdeeKcal,
    Expression<String>? formulaVersion,
    Expression<String>? sourceNote,
    Expression<bool>? isPortionOnlyMode,
    Expression<String>? targetSource,
    Expression<String>? effectiveDateKey,
    Expression<String>? scope,
    Expression<bool>? carbsAutoFromRemainder,
    Expression<bool>? fatAutoFromRemainder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (targetKcal != null) 'target_kcal': targetKcal,
      if (proteinG != null) 'protein_g': proteinG,
      if (carbsG != null) 'carbs_g': carbsG,
      if (fatG != null) 'fat_g': fatG,
      if (fiberG != null) 'fiber_g': fiberG,
      if (hydrationMl != null) 'hydration_ml': hydrationMl,
      if (bmrKcal != null) 'bmr_kcal': bmrKcal,
      if (tdeeKcal != null) 'tdee_kcal': tdeeKcal,
      if (formulaVersion != null) 'formula_version': formulaVersion,
      if (sourceNote != null) 'source_note': sourceNote,
      if (isPortionOnlyMode != null) 'is_portion_only_mode': isPortionOnlyMode,
      if (targetSource != null) 'target_source': targetSource,
      if (effectiveDateKey != null) 'effective_date_key': effectiveDateKey,
      if (scope != null) 'scope': scope,
      if (carbsAutoFromRemainder != null)
        'carbs_auto_from_remainder': carbsAutoFromRemainder,
      if (fatAutoFromRemainder != null)
        'fat_auto_from_remainder': fatAutoFromRemainder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  NutritionTargetsCompanion copyWith(
      {Value<int>? id,
      Value<int>? profileId,
      Value<int?>? targetKcal,
      Value<int?>? proteinG,
      Value<int?>? carbsG,
      Value<int?>? fatG,
      Value<int?>? fiberG,
      Value<int>? hydrationMl,
      Value<int?>? bmrKcal,
      Value<int?>? tdeeKcal,
      Value<String>? formulaVersion,
      Value<String>? sourceNote,
      Value<bool>? isPortionOnlyMode,
      Value<String>? targetSource,
      Value<String?>? effectiveDateKey,
      Value<String>? scope,
      Value<bool>? carbsAutoFromRemainder,
      Value<bool>? fatAutoFromRemainder,
      Value<DateTime>? createdAt}) {
    return NutritionTargetsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      targetKcal: targetKcal ?? this.targetKcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      fiberG: fiberG ?? this.fiberG,
      hydrationMl: hydrationMl ?? this.hydrationMl,
      bmrKcal: bmrKcal ?? this.bmrKcal,
      tdeeKcal: tdeeKcal ?? this.tdeeKcal,
      formulaVersion: formulaVersion ?? this.formulaVersion,
      sourceNote: sourceNote ?? this.sourceNote,
      isPortionOnlyMode: isPortionOnlyMode ?? this.isPortionOnlyMode,
      targetSource: targetSource ?? this.targetSource,
      effectiveDateKey: effectiveDateKey ?? this.effectiveDateKey,
      scope: scope ?? this.scope,
      carbsAutoFromRemainder:
          carbsAutoFromRemainder ?? this.carbsAutoFromRemainder,
      fatAutoFromRemainder: fatAutoFromRemainder ?? this.fatAutoFromRemainder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<int>(profileId.value);
    }
    if (targetKcal.present) {
      map['target_kcal'] = Variable<int>(targetKcal.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<int>(proteinG.value);
    }
    if (carbsG.present) {
      map['carbs_g'] = Variable<int>(carbsG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<int>(fatG.value);
    }
    if (fiberG.present) {
      map['fiber_g'] = Variable<int>(fiberG.value);
    }
    if (hydrationMl.present) {
      map['hydration_ml'] = Variable<int>(hydrationMl.value);
    }
    if (bmrKcal.present) {
      map['bmr_kcal'] = Variable<int>(bmrKcal.value);
    }
    if (tdeeKcal.present) {
      map['tdee_kcal'] = Variable<int>(tdeeKcal.value);
    }
    if (formulaVersion.present) {
      map['formula_version'] = Variable<String>(formulaVersion.value);
    }
    if (sourceNote.present) {
      map['source_note'] = Variable<String>(sourceNote.value);
    }
    if (isPortionOnlyMode.present) {
      map['is_portion_only_mode'] = Variable<bool>(isPortionOnlyMode.value);
    }
    if (targetSource.present) {
      map['target_source'] = Variable<String>(targetSource.value);
    }
    if (effectiveDateKey.present) {
      map['effective_date_key'] = Variable<String>(effectiveDateKey.value);
    }
    if (scope.present) {
      map['scope'] = Variable<String>(scope.value);
    }
    if (carbsAutoFromRemainder.present) {
      map['carbs_auto_from_remainder'] =
          Variable<bool>(carbsAutoFromRemainder.value);
    }
    if (fatAutoFromRemainder.present) {
      map['fat_auto_from_remainder'] =
          Variable<bool>(fatAutoFromRemainder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NutritionTargetsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('targetKcal: $targetKcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('hydrationMl: $hydrationMl, ')
          ..write('bmrKcal: $bmrKcal, ')
          ..write('tdeeKcal: $tdeeKcal, ')
          ..write('formulaVersion: $formulaVersion, ')
          ..write('sourceNote: $sourceNote, ')
          ..write('isPortionOnlyMode: $isPortionOnlyMode, ')
          ..write('targetSource: $targetSource, ')
          ..write('effectiveDateKey: $effectiveDateKey, ')
          ..write('scope: $scope, ')
          ..write('carbsAutoFromRemainder: $carbsAutoFromRemainder, ')
          ..write('fatAutoFromRemainder: $fatAutoFromRemainder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FoodItemsTable extends FoodItems
    with TableInfo<$FoodItemsTable, FoodItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _altNamesMeta =
      const VerificationMeta('altNames');
  @override
  late final GeneratedColumn<String> altNames = GeneratedColumn<String>(
      'alt_names', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('cooked'));
  static const VerificationMeta _kcalPer100gMeta =
      const VerificationMeta('kcalPer100g');
  @override
  late final GeneratedColumn<int> kcalPer100g = GeneratedColumn<int>(
      'kcal_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _proteinGX10Per100gMeta =
      const VerificationMeta('proteinGX10Per100g');
  @override
  late final GeneratedColumn<int> proteinGX10Per100g = GeneratedColumn<int>(
      'protein_g_x10_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _carbsGX10Per100gMeta =
      const VerificationMeta('carbsGX10Per100g');
  @override
  late final GeneratedColumn<int> carbsGX10Per100g = GeneratedColumn<int>(
      'carbs_g_x10_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fatGX10Per100gMeta =
      const VerificationMeta('fatGX10Per100g');
  @override
  late final GeneratedColumn<int> fatGX10Per100g = GeneratedColumn<int>(
      'fat_g_x10_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fiberGX10Per100gMeta =
      const VerificationMeta('fiberGX10Per100g');
  @override
  late final GeneratedColumn<int> fiberGX10Per100g = GeneratedColumn<int>(
      'fiber_g_x10_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _sodiumMgPer100gMeta =
      const VerificationMeta('sodiumMgPer100g');
  @override
  late final GeneratedColumn<int> sodiumMgPer100g = GeneratedColumn<int>(
      'sodium_mg_per100g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dataSourceMeta =
      const VerificationMeta('dataSource');
  @override
  late final GeneratedColumn<String> dataSource = GeneratedColumn<String>(
      'data_source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceDetailMeta =
      const VerificationMeta('sourceDetail');
  @override
  late final GeneratedColumn<String> sourceDetail = GeneratedColumn<String>(
      'source_detail', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _completenessScoreMeta =
      const VerificationMeta('completenessScore');
  @override
  late final GeneratedColumn<int> completenessScore = GeneratedColumn<int>(
      'completeness_score', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(100));
  static const VerificationMeta _estimatedPriceIdrPer100gMeta =
      const VerificationMeta('estimatedPriceIdrPer100g');
  @override
  late final GeneratedColumn<int> estimatedPriceIdrPer100g =
      GeneratedColumn<int>('estimated_price_idr_per100g', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _prepTimeMinutesMeta =
      const VerificationMeta('prepTimeMinutes');
  @override
  late final GeneratedColumn<int> prepTimeMinutes = GeneratedColumn<int>(
      'prep_time_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(10));
  static const VerificationMeta _noCookMeta = const VerificationMeta('noCook');
  @override
  late final GeneratedColumn<bool> noCook = GeneratedColumn<bool>(
      'no_cook', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("no_cook" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _allergenTagsJsonMeta =
      const VerificationMeta('allergenTagsJson');
  @override
  late final GeneratedColumn<String> allergenTagsJson = GeneratedColumn<String>(
      'allergen_tags_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isMyFoodMeta =
      const VerificationMeta('isMyFood');
  @override
  late final GeneratedColumn<bool> isMyFood = GeneratedColumn<bool>(
      'is_my_food', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_my_food" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _confidenceLevelMeta =
      const VerificationMeta('confidenceLevel');
  @override
  late final GeneratedColumn<String> confidenceLevel = GeneratedColumn<String>(
      'confidence_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('medium'));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        altNames,
        category,
        state,
        kcalPer100g,
        proteinGX10Per100g,
        carbsGX10Per100g,
        fatGX10Per100g,
        fiberGX10Per100g,
        sodiumMgPer100g,
        dataSource,
        sourceDetail,
        completenessScore,
        estimatedPriceIdrPer100g,
        prepTimeMinutes,
        noCook,
        allergenTagsJson,
        isFavorite,
        isMyFood,
        confidenceLevel,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_items';
  @override
  VerificationContext validateIntegrity(Insertable<FoodItem> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('alt_names')) {
      context.handle(_altNamesMeta,
          altNames.isAcceptableOrUnknown(data['alt_names']!, _altNamesMeta));
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('kcal_per100g')) {
      context.handle(
          _kcalPer100gMeta,
          kcalPer100g.isAcceptableOrUnknown(
              data['kcal_per100g']!, _kcalPer100gMeta));
    }
    if (data.containsKey('protein_g_x10_per100g')) {
      context.handle(
          _proteinGX10Per100gMeta,
          proteinGX10Per100g.isAcceptableOrUnknown(
              data['protein_g_x10_per100g']!, _proteinGX10Per100gMeta));
    }
    if (data.containsKey('carbs_g_x10_per100g')) {
      context.handle(
          _carbsGX10Per100gMeta,
          carbsGX10Per100g.isAcceptableOrUnknown(
              data['carbs_g_x10_per100g']!, _carbsGX10Per100gMeta));
    }
    if (data.containsKey('fat_g_x10_per100g')) {
      context.handle(
          _fatGX10Per100gMeta,
          fatGX10Per100g.isAcceptableOrUnknown(
              data['fat_g_x10_per100g']!, _fatGX10Per100gMeta));
    }
    if (data.containsKey('fiber_g_x10_per100g')) {
      context.handle(
          _fiberGX10Per100gMeta,
          fiberGX10Per100g.isAcceptableOrUnknown(
              data['fiber_g_x10_per100g']!, _fiberGX10Per100gMeta));
    }
    if (data.containsKey('sodium_mg_per100g')) {
      context.handle(
          _sodiumMgPer100gMeta,
          sodiumMgPer100g.isAcceptableOrUnknown(
              data['sodium_mg_per100g']!, _sodiumMgPer100gMeta));
    }
    if (data.containsKey('data_source')) {
      context.handle(
          _dataSourceMeta,
          dataSource.isAcceptableOrUnknown(
              data['data_source']!, _dataSourceMeta));
    } else if (isInserting) {
      context.missing(_dataSourceMeta);
    }
    if (data.containsKey('source_detail')) {
      context.handle(
          _sourceDetailMeta,
          sourceDetail.isAcceptableOrUnknown(
              data['source_detail']!, _sourceDetailMeta));
    } else if (isInserting) {
      context.missing(_sourceDetailMeta);
    }
    if (data.containsKey('completeness_score')) {
      context.handle(
          _completenessScoreMeta,
          completenessScore.isAcceptableOrUnknown(
              data['completeness_score']!, _completenessScoreMeta));
    }
    if (data.containsKey('estimated_price_idr_per100g')) {
      context.handle(
          _estimatedPriceIdrPer100gMeta,
          estimatedPriceIdrPer100g.isAcceptableOrUnknown(
              data['estimated_price_idr_per100g']!,
              _estimatedPriceIdrPer100gMeta));
    }
    if (data.containsKey('prep_time_minutes')) {
      context.handle(
          _prepTimeMinutesMeta,
          prepTimeMinutes.isAcceptableOrUnknown(
              data['prep_time_minutes']!, _prepTimeMinutesMeta));
    }
    if (data.containsKey('no_cook')) {
      context.handle(_noCookMeta,
          noCook.isAcceptableOrUnknown(data['no_cook']!, _noCookMeta));
    }
    if (data.containsKey('allergen_tags_json')) {
      context.handle(
          _allergenTagsJsonMeta,
          allergenTagsJson.isAcceptableOrUnknown(
              data['allergen_tags_json']!, _allergenTagsJsonMeta));
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    if (data.containsKey('is_my_food')) {
      context.handle(_isMyFoodMeta,
          isMyFood.isAcceptableOrUnknown(data['is_my_food']!, _isMyFoodMeta));
    }
    if (data.containsKey('confidence_level')) {
      context.handle(
          _confidenceLevelMeta,
          confidenceLevel.isAcceptableOrUnknown(
              data['confidence_level']!, _confidenceLevelMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodItem(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      altNames: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}alt_names'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!,
      kcalPer100g: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}kcal_per100g']),
      proteinGX10Per100g: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}protein_g_x10_per100g']),
      carbsGX10Per100g: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}carbs_g_x10_per100g']),
      fatGX10Per100g: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fat_g_x10_per100g']),
      fiberGX10Per100g: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}fiber_g_x10_per100g']),
      sodiumMgPer100g: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sodium_mg_per100g']),
      dataSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_source'])!,
      sourceDetail: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_detail'])!,
      completenessScore: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}completeness_score'])!,
      estimatedPriceIdrPer100g: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}estimated_price_idr_per100g']),
      prepTimeMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}prep_time_minutes'])!,
      noCook: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}no_cook'])!,
      allergenTagsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}allergen_tags_json'])!,
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
      isMyFood: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_my_food'])!,
      confidenceLevel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}confidence_level'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FoodItemsTable createAlias(String alias) {
    return $FoodItemsTable(attachedDatabase, alias);
  }
}

class FoodItem extends DataClass implements Insertable<FoodItem> {
  final int id;
  final String name;
  final String altNames;
  final String category;
  final String state;
  final int? kcalPer100g;
  final int? proteinGX10Per100g;
  final int? carbsGX10Per100g;
  final int? fatGX10Per100g;
  final int? fiberGX10Per100g;
  final int? sodiumMgPer100g;
  final String dataSource;
  final String sourceDetail;
  final int completenessScore;
  final int? estimatedPriceIdrPer100g;
  final int prepTimeMinutes;
  final bool noCook;
  final String allergenTagsJson;
  final bool isFavorite;
  final bool isMyFood;
  final String confidenceLevel;
  final String notes;
  final DateTime createdAt;
  const FoodItem(
      {required this.id,
      required this.name,
      required this.altNames,
      required this.category,
      required this.state,
      this.kcalPer100g,
      this.proteinGX10Per100g,
      this.carbsGX10Per100g,
      this.fatGX10Per100g,
      this.fiberGX10Per100g,
      this.sodiumMgPer100g,
      required this.dataSource,
      required this.sourceDetail,
      required this.completenessScore,
      this.estimatedPriceIdrPer100g,
      required this.prepTimeMinutes,
      required this.noCook,
      required this.allergenTagsJson,
      required this.isFavorite,
      required this.isMyFood,
      required this.confidenceLevel,
      required this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['alt_names'] = Variable<String>(altNames);
    map['category'] = Variable<String>(category);
    map['state'] = Variable<String>(state);
    if (!nullToAbsent || kcalPer100g != null) {
      map['kcal_per100g'] = Variable<int>(kcalPer100g);
    }
    if (!nullToAbsent || proteinGX10Per100g != null) {
      map['protein_g_x10_per100g'] = Variable<int>(proteinGX10Per100g);
    }
    if (!nullToAbsent || carbsGX10Per100g != null) {
      map['carbs_g_x10_per100g'] = Variable<int>(carbsGX10Per100g);
    }
    if (!nullToAbsent || fatGX10Per100g != null) {
      map['fat_g_x10_per100g'] = Variable<int>(fatGX10Per100g);
    }
    if (!nullToAbsent || fiberGX10Per100g != null) {
      map['fiber_g_x10_per100g'] = Variable<int>(fiberGX10Per100g);
    }
    if (!nullToAbsent || sodiumMgPer100g != null) {
      map['sodium_mg_per100g'] = Variable<int>(sodiumMgPer100g);
    }
    map['data_source'] = Variable<String>(dataSource);
    map['source_detail'] = Variable<String>(sourceDetail);
    map['completeness_score'] = Variable<int>(completenessScore);
    if (!nullToAbsent || estimatedPriceIdrPer100g != null) {
      map['estimated_price_idr_per100g'] =
          Variable<int>(estimatedPriceIdrPer100g);
    }
    map['prep_time_minutes'] = Variable<int>(prepTimeMinutes);
    map['no_cook'] = Variable<bool>(noCook);
    map['allergen_tags_json'] = Variable<String>(allergenTagsJson);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_my_food'] = Variable<bool>(isMyFood);
    map['confidence_level'] = Variable<String>(confidenceLevel);
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FoodItemsCompanion toCompanion(bool nullToAbsent) {
    return FoodItemsCompanion(
      id: Value(id),
      name: Value(name),
      altNames: Value(altNames),
      category: Value(category),
      state: Value(state),
      kcalPer100g: kcalPer100g == null && nullToAbsent
          ? const Value.absent()
          : Value(kcalPer100g),
      proteinGX10Per100g: proteinGX10Per100g == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinGX10Per100g),
      carbsGX10Per100g: carbsGX10Per100g == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsGX10Per100g),
      fatGX10Per100g: fatGX10Per100g == null && nullToAbsent
          ? const Value.absent()
          : Value(fatGX10Per100g),
      fiberGX10Per100g: fiberGX10Per100g == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberGX10Per100g),
      sodiumMgPer100g: sodiumMgPer100g == null && nullToAbsent
          ? const Value.absent()
          : Value(sodiumMgPer100g),
      dataSource: Value(dataSource),
      sourceDetail: Value(sourceDetail),
      completenessScore: Value(completenessScore),
      estimatedPriceIdrPer100g: estimatedPriceIdrPer100g == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedPriceIdrPer100g),
      prepTimeMinutes: Value(prepTimeMinutes),
      noCook: Value(noCook),
      allergenTagsJson: Value(allergenTagsJson),
      isFavorite: Value(isFavorite),
      isMyFood: Value(isMyFood),
      confidenceLevel: Value(confidenceLevel),
      notes: Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory FoodItem.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodItem(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      altNames: serializer.fromJson<String>(json['altNames']),
      category: serializer.fromJson<String>(json['category']),
      state: serializer.fromJson<String>(json['state']),
      kcalPer100g: serializer.fromJson<int?>(json['kcalPer100g']),
      proteinGX10Per100g: serializer.fromJson<int?>(json['proteinGX10Per100g']),
      carbsGX10Per100g: serializer.fromJson<int?>(json['carbsGX10Per100g']),
      fatGX10Per100g: serializer.fromJson<int?>(json['fatGX10Per100g']),
      fiberGX10Per100g: serializer.fromJson<int?>(json['fiberGX10Per100g']),
      sodiumMgPer100g: serializer.fromJson<int?>(json['sodiumMgPer100g']),
      dataSource: serializer.fromJson<String>(json['dataSource']),
      sourceDetail: serializer.fromJson<String>(json['sourceDetail']),
      completenessScore: serializer.fromJson<int>(json['completenessScore']),
      estimatedPriceIdrPer100g:
          serializer.fromJson<int?>(json['estimatedPriceIdrPer100g']),
      prepTimeMinutes: serializer.fromJson<int>(json['prepTimeMinutes']),
      noCook: serializer.fromJson<bool>(json['noCook']),
      allergenTagsJson: serializer.fromJson<String>(json['allergenTagsJson']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      isMyFood: serializer.fromJson<bool>(json['isMyFood']),
      confidenceLevel: serializer.fromJson<String>(json['confidenceLevel']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'altNames': serializer.toJson<String>(altNames),
      'category': serializer.toJson<String>(category),
      'state': serializer.toJson<String>(state),
      'kcalPer100g': serializer.toJson<int?>(kcalPer100g),
      'proteinGX10Per100g': serializer.toJson<int?>(proteinGX10Per100g),
      'carbsGX10Per100g': serializer.toJson<int?>(carbsGX10Per100g),
      'fatGX10Per100g': serializer.toJson<int?>(fatGX10Per100g),
      'fiberGX10Per100g': serializer.toJson<int?>(fiberGX10Per100g),
      'sodiumMgPer100g': serializer.toJson<int?>(sodiumMgPer100g),
      'dataSource': serializer.toJson<String>(dataSource),
      'sourceDetail': serializer.toJson<String>(sourceDetail),
      'completenessScore': serializer.toJson<int>(completenessScore),
      'estimatedPriceIdrPer100g':
          serializer.toJson<int?>(estimatedPriceIdrPer100g),
      'prepTimeMinutes': serializer.toJson<int>(prepTimeMinutes),
      'noCook': serializer.toJson<bool>(noCook),
      'allergenTagsJson': serializer.toJson<String>(allergenTagsJson),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'isMyFood': serializer.toJson<bool>(isMyFood),
      'confidenceLevel': serializer.toJson<String>(confidenceLevel),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FoodItem copyWith(
          {int? id,
          String? name,
          String? altNames,
          String? category,
          String? state,
          Value<int?> kcalPer100g = const Value.absent(),
          Value<int?> proteinGX10Per100g = const Value.absent(),
          Value<int?> carbsGX10Per100g = const Value.absent(),
          Value<int?> fatGX10Per100g = const Value.absent(),
          Value<int?> fiberGX10Per100g = const Value.absent(),
          Value<int?> sodiumMgPer100g = const Value.absent(),
          String? dataSource,
          String? sourceDetail,
          int? completenessScore,
          Value<int?> estimatedPriceIdrPer100g = const Value.absent(),
          int? prepTimeMinutes,
          bool? noCook,
          String? allergenTagsJson,
          bool? isFavorite,
          bool? isMyFood,
          String? confidenceLevel,
          String? notes,
          DateTime? createdAt}) =>
      FoodItem(
        id: id ?? this.id,
        name: name ?? this.name,
        altNames: altNames ?? this.altNames,
        category: category ?? this.category,
        state: state ?? this.state,
        kcalPer100g: kcalPer100g.present ? kcalPer100g.value : this.kcalPer100g,
        proteinGX10Per100g: proteinGX10Per100g.present
            ? proteinGX10Per100g.value
            : this.proteinGX10Per100g,
        carbsGX10Per100g: carbsGX10Per100g.present
            ? carbsGX10Per100g.value
            : this.carbsGX10Per100g,
        fatGX10Per100g:
            fatGX10Per100g.present ? fatGX10Per100g.value : this.fatGX10Per100g,
        fiberGX10Per100g: fiberGX10Per100g.present
            ? fiberGX10Per100g.value
            : this.fiberGX10Per100g,
        sodiumMgPer100g: sodiumMgPer100g.present
            ? sodiumMgPer100g.value
            : this.sodiumMgPer100g,
        dataSource: dataSource ?? this.dataSource,
        sourceDetail: sourceDetail ?? this.sourceDetail,
        completenessScore: completenessScore ?? this.completenessScore,
        estimatedPriceIdrPer100g: estimatedPriceIdrPer100g.present
            ? estimatedPriceIdrPer100g.value
            : this.estimatedPriceIdrPer100g,
        prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
        noCook: noCook ?? this.noCook,
        allergenTagsJson: allergenTagsJson ?? this.allergenTagsJson,
        isFavorite: isFavorite ?? this.isFavorite,
        isMyFood: isMyFood ?? this.isMyFood,
        confidenceLevel: confidenceLevel ?? this.confidenceLevel,
        notes: notes ?? this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  FoodItem copyWithCompanion(FoodItemsCompanion data) {
    return FoodItem(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      altNames: data.altNames.present ? data.altNames.value : this.altNames,
      category: data.category.present ? data.category.value : this.category,
      state: data.state.present ? data.state.value : this.state,
      kcalPer100g:
          data.kcalPer100g.present ? data.kcalPer100g.value : this.kcalPer100g,
      proteinGX10Per100g: data.proteinGX10Per100g.present
          ? data.proteinGX10Per100g.value
          : this.proteinGX10Per100g,
      carbsGX10Per100g: data.carbsGX10Per100g.present
          ? data.carbsGX10Per100g.value
          : this.carbsGX10Per100g,
      fatGX10Per100g: data.fatGX10Per100g.present
          ? data.fatGX10Per100g.value
          : this.fatGX10Per100g,
      fiberGX10Per100g: data.fiberGX10Per100g.present
          ? data.fiberGX10Per100g.value
          : this.fiberGX10Per100g,
      sodiumMgPer100g: data.sodiumMgPer100g.present
          ? data.sodiumMgPer100g.value
          : this.sodiumMgPer100g,
      dataSource:
          data.dataSource.present ? data.dataSource.value : this.dataSource,
      sourceDetail: data.sourceDetail.present
          ? data.sourceDetail.value
          : this.sourceDetail,
      completenessScore: data.completenessScore.present
          ? data.completenessScore.value
          : this.completenessScore,
      estimatedPriceIdrPer100g: data.estimatedPriceIdrPer100g.present
          ? data.estimatedPriceIdrPer100g.value
          : this.estimatedPriceIdrPer100g,
      prepTimeMinutes: data.prepTimeMinutes.present
          ? data.prepTimeMinutes.value
          : this.prepTimeMinutes,
      noCook: data.noCook.present ? data.noCook.value : this.noCook,
      allergenTagsJson: data.allergenTagsJson.present
          ? data.allergenTagsJson.value
          : this.allergenTagsJson,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
      isMyFood: data.isMyFood.present ? data.isMyFood.value : this.isMyFood,
      confidenceLevel: data.confidenceLevel.present
          ? data.confidenceLevel.value
          : this.confidenceLevel,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodItem(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('altNames: $altNames, ')
          ..write('category: $category, ')
          ..write('state: $state, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinGX10Per100g: $proteinGX10Per100g, ')
          ..write('carbsGX10Per100g: $carbsGX10Per100g, ')
          ..write('fatGX10Per100g: $fatGX10Per100g, ')
          ..write('fiberGX10Per100g: $fiberGX10Per100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('dataSource: $dataSource, ')
          ..write('sourceDetail: $sourceDetail, ')
          ..write('completenessScore: $completenessScore, ')
          ..write('estimatedPriceIdrPer100g: $estimatedPriceIdrPer100g, ')
          ..write('prepTimeMinutes: $prepTimeMinutes, ')
          ..write('noCook: $noCook, ')
          ..write('allergenTagsJson: $allergenTagsJson, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isMyFood: $isMyFood, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
        id,
        name,
        altNames,
        category,
        state,
        kcalPer100g,
        proteinGX10Per100g,
        carbsGX10Per100g,
        fatGX10Per100g,
        fiberGX10Per100g,
        sodiumMgPer100g,
        dataSource,
        sourceDetail,
        completenessScore,
        estimatedPriceIdrPer100g,
        prepTimeMinutes,
        noCook,
        allergenTagsJson,
        isFavorite,
        isMyFood,
        confidenceLevel,
        notes,
        createdAt
      ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodItem &&
          other.id == this.id &&
          other.name == this.name &&
          other.altNames == this.altNames &&
          other.category == this.category &&
          other.state == this.state &&
          other.kcalPer100g == this.kcalPer100g &&
          other.proteinGX10Per100g == this.proteinGX10Per100g &&
          other.carbsGX10Per100g == this.carbsGX10Per100g &&
          other.fatGX10Per100g == this.fatGX10Per100g &&
          other.fiberGX10Per100g == this.fiberGX10Per100g &&
          other.sodiumMgPer100g == this.sodiumMgPer100g &&
          other.dataSource == this.dataSource &&
          other.sourceDetail == this.sourceDetail &&
          other.completenessScore == this.completenessScore &&
          other.estimatedPriceIdrPer100g == this.estimatedPriceIdrPer100g &&
          other.prepTimeMinutes == this.prepTimeMinutes &&
          other.noCook == this.noCook &&
          other.allergenTagsJson == this.allergenTagsJson &&
          other.isFavorite == this.isFavorite &&
          other.isMyFood == this.isMyFood &&
          other.confidenceLevel == this.confidenceLevel &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class FoodItemsCompanion extends UpdateCompanion<FoodItem> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> altNames;
  final Value<String> category;
  final Value<String> state;
  final Value<int?> kcalPer100g;
  final Value<int?> proteinGX10Per100g;
  final Value<int?> carbsGX10Per100g;
  final Value<int?> fatGX10Per100g;
  final Value<int?> fiberGX10Per100g;
  final Value<int?> sodiumMgPer100g;
  final Value<String> dataSource;
  final Value<String> sourceDetail;
  final Value<int> completenessScore;
  final Value<int?> estimatedPriceIdrPer100g;
  final Value<int> prepTimeMinutes;
  final Value<bool> noCook;
  final Value<String> allergenTagsJson;
  final Value<bool> isFavorite;
  final Value<bool> isMyFood;
  final Value<String> confidenceLevel;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  const FoodItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.altNames = const Value.absent(),
    this.category = const Value.absent(),
    this.state = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinGX10Per100g = const Value.absent(),
    this.carbsGX10Per100g = const Value.absent(),
    this.fatGX10Per100g = const Value.absent(),
    this.fiberGX10Per100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.sourceDetail = const Value.absent(),
    this.completenessScore = const Value.absent(),
    this.estimatedPriceIdrPer100g = const Value.absent(),
    this.prepTimeMinutes = const Value.absent(),
    this.noCook = const Value.absent(),
    this.allergenTagsJson = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isMyFood = const Value.absent(),
    this.confidenceLevel = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FoodItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.altNames = const Value.absent(),
    required String category,
    this.state = const Value.absent(),
    this.kcalPer100g = const Value.absent(),
    this.proteinGX10Per100g = const Value.absent(),
    this.carbsGX10Per100g = const Value.absent(),
    this.fatGX10Per100g = const Value.absent(),
    this.fiberGX10Per100g = const Value.absent(),
    this.sodiumMgPer100g = const Value.absent(),
    required String dataSource,
    required String sourceDetail,
    this.completenessScore = const Value.absent(),
    this.estimatedPriceIdrPer100g = const Value.absent(),
    this.prepTimeMinutes = const Value.absent(),
    this.noCook = const Value.absent(),
    this.allergenTagsJson = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isMyFood = const Value.absent(),
    this.confidenceLevel = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : name = Value(name),
        category = Value(category),
        dataSource = Value(dataSource),
        sourceDetail = Value(sourceDetail);
  static Insertable<FoodItem> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? altNames,
    Expression<String>? category,
    Expression<String>? state,
    Expression<int>? kcalPer100g,
    Expression<int>? proteinGX10Per100g,
    Expression<int>? carbsGX10Per100g,
    Expression<int>? fatGX10Per100g,
    Expression<int>? fiberGX10Per100g,
    Expression<int>? sodiumMgPer100g,
    Expression<String>? dataSource,
    Expression<String>? sourceDetail,
    Expression<int>? completenessScore,
    Expression<int>? estimatedPriceIdrPer100g,
    Expression<int>? prepTimeMinutes,
    Expression<bool>? noCook,
    Expression<String>? allergenTagsJson,
    Expression<bool>? isFavorite,
    Expression<bool>? isMyFood,
    Expression<String>? confidenceLevel,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (altNames != null) 'alt_names': altNames,
      if (category != null) 'category': category,
      if (state != null) 'state': state,
      if (kcalPer100g != null) 'kcal_per100g': kcalPer100g,
      if (proteinGX10Per100g != null)
        'protein_g_x10_per100g': proteinGX10Per100g,
      if (carbsGX10Per100g != null) 'carbs_g_x10_per100g': carbsGX10Per100g,
      if (fatGX10Per100g != null) 'fat_g_x10_per100g': fatGX10Per100g,
      if (fiberGX10Per100g != null) 'fiber_g_x10_per100g': fiberGX10Per100g,
      if (sodiumMgPer100g != null) 'sodium_mg_per100g': sodiumMgPer100g,
      if (dataSource != null) 'data_source': dataSource,
      if (sourceDetail != null) 'source_detail': sourceDetail,
      if (completenessScore != null) 'completeness_score': completenessScore,
      if (estimatedPriceIdrPer100g != null)
        'estimated_price_idr_per100g': estimatedPriceIdrPer100g,
      if (prepTimeMinutes != null) 'prep_time_minutes': prepTimeMinutes,
      if (noCook != null) 'no_cook': noCook,
      if (allergenTagsJson != null) 'allergen_tags_json': allergenTagsJson,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isMyFood != null) 'is_my_food': isMyFood,
      if (confidenceLevel != null) 'confidence_level': confidenceLevel,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FoodItemsCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? altNames,
      Value<String>? category,
      Value<String>? state,
      Value<int?>? kcalPer100g,
      Value<int?>? proteinGX10Per100g,
      Value<int?>? carbsGX10Per100g,
      Value<int?>? fatGX10Per100g,
      Value<int?>? fiberGX10Per100g,
      Value<int?>? sodiumMgPer100g,
      Value<String>? dataSource,
      Value<String>? sourceDetail,
      Value<int>? completenessScore,
      Value<int?>? estimatedPriceIdrPer100g,
      Value<int>? prepTimeMinutes,
      Value<bool>? noCook,
      Value<String>? allergenTagsJson,
      Value<bool>? isFavorite,
      Value<bool>? isMyFood,
      Value<String>? confidenceLevel,
      Value<String>? notes,
      Value<DateTime>? createdAt}) {
    return FoodItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      altNames: altNames ?? this.altNames,
      category: category ?? this.category,
      state: state ?? this.state,
      kcalPer100g: kcalPer100g ?? this.kcalPer100g,
      proteinGX10Per100g: proteinGX10Per100g ?? this.proteinGX10Per100g,
      carbsGX10Per100g: carbsGX10Per100g ?? this.carbsGX10Per100g,
      fatGX10Per100g: fatGX10Per100g ?? this.fatGX10Per100g,
      fiberGX10Per100g: fiberGX10Per100g ?? this.fiberGX10Per100g,
      sodiumMgPer100g: sodiumMgPer100g ?? this.sodiumMgPer100g,
      dataSource: dataSource ?? this.dataSource,
      sourceDetail: sourceDetail ?? this.sourceDetail,
      completenessScore: completenessScore ?? this.completenessScore,
      estimatedPriceIdrPer100g:
          estimatedPriceIdrPer100g ?? this.estimatedPriceIdrPer100g,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      noCook: noCook ?? this.noCook,
      allergenTagsJson: allergenTagsJson ?? this.allergenTagsJson,
      isFavorite: isFavorite ?? this.isFavorite,
      isMyFood: isMyFood ?? this.isMyFood,
      confidenceLevel: confidenceLevel ?? this.confidenceLevel,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (altNames.present) {
      map['alt_names'] = Variable<String>(altNames.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (kcalPer100g.present) {
      map['kcal_per100g'] = Variable<int>(kcalPer100g.value);
    }
    if (proteinGX10Per100g.present) {
      map['protein_g_x10_per100g'] = Variable<int>(proteinGX10Per100g.value);
    }
    if (carbsGX10Per100g.present) {
      map['carbs_g_x10_per100g'] = Variable<int>(carbsGX10Per100g.value);
    }
    if (fatGX10Per100g.present) {
      map['fat_g_x10_per100g'] = Variable<int>(fatGX10Per100g.value);
    }
    if (fiberGX10Per100g.present) {
      map['fiber_g_x10_per100g'] = Variable<int>(fiberGX10Per100g.value);
    }
    if (sodiumMgPer100g.present) {
      map['sodium_mg_per100g'] = Variable<int>(sodiumMgPer100g.value);
    }
    if (dataSource.present) {
      map['data_source'] = Variable<String>(dataSource.value);
    }
    if (sourceDetail.present) {
      map['source_detail'] = Variable<String>(sourceDetail.value);
    }
    if (completenessScore.present) {
      map['completeness_score'] = Variable<int>(completenessScore.value);
    }
    if (estimatedPriceIdrPer100g.present) {
      map['estimated_price_idr_per100g'] =
          Variable<int>(estimatedPriceIdrPer100g.value);
    }
    if (prepTimeMinutes.present) {
      map['prep_time_minutes'] = Variable<int>(prepTimeMinutes.value);
    }
    if (noCook.present) {
      map['no_cook'] = Variable<bool>(noCook.value);
    }
    if (allergenTagsJson.present) {
      map['allergen_tags_json'] = Variable<String>(allergenTagsJson.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isMyFood.present) {
      map['is_my_food'] = Variable<bool>(isMyFood.value);
    }
    if (confidenceLevel.present) {
      map['confidence_level'] = Variable<String>(confidenceLevel.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('altNames: $altNames, ')
          ..write('category: $category, ')
          ..write('state: $state, ')
          ..write('kcalPer100g: $kcalPer100g, ')
          ..write('proteinGX10Per100g: $proteinGX10Per100g, ')
          ..write('carbsGX10Per100g: $carbsGX10Per100g, ')
          ..write('fatGX10Per100g: $fatGX10Per100g, ')
          ..write('fiberGX10Per100g: $fiberGX10Per100g, ')
          ..write('sodiumMgPer100g: $sodiumMgPer100g, ')
          ..write('dataSource: $dataSource, ')
          ..write('sourceDetail: $sourceDetail, ')
          ..write('completenessScore: $completenessScore, ')
          ..write('estimatedPriceIdrPer100g: $estimatedPriceIdrPer100g, ')
          ..write('prepTimeMinutes: $prepTimeMinutes, ')
          ..write('noCook: $noCook, ')
          ..write('allergenTagsJson: $allergenTagsJson, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isMyFood: $isMyFood, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FoodPortionsTable extends FoodPortions
    with TableInfo<$FoodPortionsTable, FoodPortion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodPortionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
      'food_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_items (id) ON DELETE CASCADE'));
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
      'label', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<int> grams = GeneratedColumn<int>(
      'grams', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _minGramsMeta =
      const VerificationMeta('minGrams');
  @override
  late final GeneratedColumn<int> minGrams = GeneratedColumn<int>(
      'min_grams', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _maxGramsMeta =
      const VerificationMeta('maxGrams');
  @override
  late final GeneratedColumn<int> maxGrams = GeneratedColumn<int>(
      'max_grams', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _isEstimatedMeta =
      const VerificationMeta('isEstimated');
  @override
  late final GeneratedColumn<bool> isEstimated = GeneratedColumn<bool>(
      'is_estimated', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_estimated" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns =>
      [id, foodId, label, grams, minGrams, maxGrams, isEstimated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_portions';
  @override
  VerificationContext validateIntegrity(Insertable<FoodPortion> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('food_id')) {
      context.handle(_foodIdMeta,
          foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta));
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
          _labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
          _gramsMeta, grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta));
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('min_grams')) {
      context.handle(_minGramsMeta,
          minGrams.isAcceptableOrUnknown(data['min_grams']!, _minGramsMeta));
    }
    if (data.containsKey('max_grams')) {
      context.handle(_maxGramsMeta,
          maxGrams.isAcceptableOrUnknown(data['max_grams']!, _maxGramsMeta));
    }
    if (data.containsKey('is_estimated')) {
      context.handle(
          _isEstimatedMeta,
          isEstimated.isAcceptableOrUnknown(
              data['is_estimated']!, _isEstimatedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodPortion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodPortion(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      foodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}food_id'])!,
      label: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      grams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grams'])!,
      minGrams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}min_grams']),
      maxGrams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}max_grams']),
      isEstimated: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_estimated'])!,
    );
  }

  @override
  $FoodPortionsTable createAlias(String alias) {
    return $FoodPortionsTable(attachedDatabase, alias);
  }
}

class FoodPortion extends DataClass implements Insertable<FoodPortion> {
  final int id;
  final int foodId;
  final String label;
  final int grams;
  final int? minGrams;
  final int? maxGrams;
  final bool isEstimated;
  const FoodPortion(
      {required this.id,
      required this.foodId,
      required this.label,
      required this.grams,
      this.minGrams,
      this.maxGrams,
      required this.isEstimated});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['food_id'] = Variable<int>(foodId);
    map['label'] = Variable<String>(label);
    map['grams'] = Variable<int>(grams);
    if (!nullToAbsent || minGrams != null) {
      map['min_grams'] = Variable<int>(minGrams);
    }
    if (!nullToAbsent || maxGrams != null) {
      map['max_grams'] = Variable<int>(maxGrams);
    }
    map['is_estimated'] = Variable<bool>(isEstimated);
    return map;
  }

  FoodPortionsCompanion toCompanion(bool nullToAbsent) {
    return FoodPortionsCompanion(
      id: Value(id),
      foodId: Value(foodId),
      label: Value(label),
      grams: Value(grams),
      minGrams: minGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(minGrams),
      maxGrams: maxGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(maxGrams),
      isEstimated: Value(isEstimated),
    );
  }

  factory FoodPortion.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodPortion(
      id: serializer.fromJson<int>(json['id']),
      foodId: serializer.fromJson<int>(json['foodId']),
      label: serializer.fromJson<String>(json['label']),
      grams: serializer.fromJson<int>(json['grams']),
      minGrams: serializer.fromJson<int?>(json['minGrams']),
      maxGrams: serializer.fromJson<int?>(json['maxGrams']),
      isEstimated: serializer.fromJson<bool>(json['isEstimated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'foodId': serializer.toJson<int>(foodId),
      'label': serializer.toJson<String>(label),
      'grams': serializer.toJson<int>(grams),
      'minGrams': serializer.toJson<int?>(minGrams),
      'maxGrams': serializer.toJson<int?>(maxGrams),
      'isEstimated': serializer.toJson<bool>(isEstimated),
    };
  }

  FoodPortion copyWith(
          {int? id,
          int? foodId,
          String? label,
          int? grams,
          Value<int?> minGrams = const Value.absent(),
          Value<int?> maxGrams = const Value.absent(),
          bool? isEstimated}) =>
      FoodPortion(
        id: id ?? this.id,
        foodId: foodId ?? this.foodId,
        label: label ?? this.label,
        grams: grams ?? this.grams,
        minGrams: minGrams.present ? minGrams.value : this.minGrams,
        maxGrams: maxGrams.present ? maxGrams.value : this.maxGrams,
        isEstimated: isEstimated ?? this.isEstimated,
      );
  FoodPortion copyWithCompanion(FoodPortionsCompanion data) {
    return FoodPortion(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      label: data.label.present ? data.label.value : this.label,
      grams: data.grams.present ? data.grams.value : this.grams,
      minGrams: data.minGrams.present ? data.minGrams.value : this.minGrams,
      maxGrams: data.maxGrams.present ? data.maxGrams.value : this.maxGrams,
      isEstimated:
          data.isEstimated.present ? data.isEstimated.value : this.isEstimated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodPortion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('label: $label, ')
          ..write('grams: $grams, ')
          ..write('minGrams: $minGrams, ')
          ..write('maxGrams: $maxGrams, ')
          ..write('isEstimated: $isEstimated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, foodId, label, grams, minGrams, maxGrams, isEstimated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodPortion &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.label == this.label &&
          other.grams == this.grams &&
          other.minGrams == this.minGrams &&
          other.maxGrams == this.maxGrams &&
          other.isEstimated == this.isEstimated);
}

class FoodPortionsCompanion extends UpdateCompanion<FoodPortion> {
  final Value<int> id;
  final Value<int> foodId;
  final Value<String> label;
  final Value<int> grams;
  final Value<int?> minGrams;
  final Value<int?> maxGrams;
  final Value<bool> isEstimated;
  const FoodPortionsCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.label = const Value.absent(),
    this.grams = const Value.absent(),
    this.minGrams = const Value.absent(),
    this.maxGrams = const Value.absent(),
    this.isEstimated = const Value.absent(),
  });
  FoodPortionsCompanion.insert({
    this.id = const Value.absent(),
    required int foodId,
    required String label,
    required int grams,
    this.minGrams = const Value.absent(),
    this.maxGrams = const Value.absent(),
    this.isEstimated = const Value.absent(),
  })  : foodId = Value(foodId),
        label = Value(label),
        grams = Value(grams);
  static Insertable<FoodPortion> custom({
    Expression<int>? id,
    Expression<int>? foodId,
    Expression<String>? label,
    Expression<int>? grams,
    Expression<int>? minGrams,
    Expression<int>? maxGrams,
    Expression<bool>? isEstimated,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (label != null) 'label': label,
      if (grams != null) 'grams': grams,
      if (minGrams != null) 'min_grams': minGrams,
      if (maxGrams != null) 'max_grams': maxGrams,
      if (isEstimated != null) 'is_estimated': isEstimated,
    });
  }

  FoodPortionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? foodId,
      Value<String>? label,
      Value<int>? grams,
      Value<int?>? minGrams,
      Value<int?>? maxGrams,
      Value<bool>? isEstimated}) {
    return FoodPortionsCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      label: label ?? this.label,
      grams: grams ?? this.grams,
      minGrams: minGrams ?? this.minGrams,
      maxGrams: maxGrams ?? this.maxGrams,
      isEstimated: isEstimated ?? this.isEstimated,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (grams.present) {
      map['grams'] = Variable<int>(grams.value);
    }
    if (minGrams.present) {
      map['min_grams'] = Variable<int>(minGrams.value);
    }
    if (maxGrams.present) {
      map['max_grams'] = Variable<int>(maxGrams.value);
    }
    if (isEstimated.present) {
      map['is_estimated'] = Variable<bool>(isEstimated.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodPortionsCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('label: $label, ')
          ..write('grams: $grams, ')
          ..write('minGrams: $minGrams, ')
          ..write('maxGrams: $maxGrams, ')
          ..write('isEstimated: $isEstimated')
          ..write(')'))
        .toString();
  }
}

class $FoodRecipesTable extends FoodRecipes
    with TableInfo<$FoodRecipesTable, FoodRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodRecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _servingsMeta =
      const VerificationMeta('servings');
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
      'servings', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _instructionsMeta =
      const VerificationMeta('instructions');
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
      'instructions', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _prepTimeMinutesMeta =
      const VerificationMeta('prepTimeMinutes');
  @override
  late final GeneratedColumn<int> prepTimeMinutes = GeneratedColumn<int>(
      'prep_time_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, servings, instructions, prepTimeMinutes, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_recipes';
  @override
  VerificationContext validateIntegrity(Insertable<FoodRecipe> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(_servingsMeta,
          servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta));
    }
    if (data.containsKey('instructions')) {
      context.handle(
          _instructionsMeta,
          instructions.isAcceptableOrUnknown(
              data['instructions']!, _instructionsMeta));
    }
    if (data.containsKey('prep_time_minutes')) {
      context.handle(
          _prepTimeMinutesMeta,
          prepTimeMinutes.isAcceptableOrUnknown(
              data['prep_time_minutes']!, _prepTimeMinutesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRecipe(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      servings: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}servings'])!,
      instructions: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}instructions'])!,
      prepTimeMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}prep_time_minutes'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $FoodRecipesTable createAlias(String alias) {
    return $FoodRecipesTable(attachedDatabase, alias);
  }
}

class FoodRecipe extends DataClass implements Insertable<FoodRecipe> {
  final int id;
  final String name;
  final int servings;
  final String instructions;
  final int prepTimeMinutes;
  final DateTime createdAt;
  const FoodRecipe(
      {required this.id,
      required this.name,
      required this.servings,
      required this.instructions,
      required this.prepTimeMinutes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['servings'] = Variable<int>(servings);
    map['instructions'] = Variable<String>(instructions);
    map['prep_time_minutes'] = Variable<int>(prepTimeMinutes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FoodRecipesCompanion toCompanion(bool nullToAbsent) {
    return FoodRecipesCompanion(
      id: Value(id),
      name: Value(name),
      servings: Value(servings),
      instructions: Value(instructions),
      prepTimeMinutes: Value(prepTimeMinutes),
      createdAt: Value(createdAt),
    );
  }

  factory FoodRecipe.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRecipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      servings: serializer.fromJson<int>(json['servings']),
      instructions: serializer.fromJson<String>(json['instructions']),
      prepTimeMinutes: serializer.fromJson<int>(json['prepTimeMinutes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'servings': serializer.toJson<int>(servings),
      'instructions': serializer.toJson<String>(instructions),
      'prepTimeMinutes': serializer.toJson<int>(prepTimeMinutes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FoodRecipe copyWith(
          {int? id,
          String? name,
          int? servings,
          String? instructions,
          int? prepTimeMinutes,
          DateTime? createdAt}) =>
      FoodRecipe(
        id: id ?? this.id,
        name: name ?? this.name,
        servings: servings ?? this.servings,
        instructions: instructions ?? this.instructions,
        prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
        createdAt: createdAt ?? this.createdAt,
      );
  FoodRecipe copyWithCompanion(FoodRecipesCompanion data) {
    return FoodRecipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      servings: data.servings.present ? data.servings.value : this.servings,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      prepTimeMinutes: data.prepTimeMinutes.present
          ? data.prepTimeMinutes.value
          : this.prepTimeMinutes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRecipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('servings: $servings, ')
          ..write('instructions: $instructions, ')
          ..write('prepTimeMinutes: $prepTimeMinutes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, servings, instructions, prepTimeMinutes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRecipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.servings == this.servings &&
          other.instructions == this.instructions &&
          other.prepTimeMinutes == this.prepTimeMinutes &&
          other.createdAt == this.createdAt);
}

class FoodRecipesCompanion extends UpdateCompanion<FoodRecipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> servings;
  final Value<String> instructions;
  final Value<int> prepTimeMinutes;
  final Value<DateTime> createdAt;
  const FoodRecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.servings = const Value.absent(),
    this.instructions = const Value.absent(),
    this.prepTimeMinutes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FoodRecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.servings = const Value.absent(),
    this.instructions = const Value.absent(),
    this.prepTimeMinutes = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<FoodRecipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? servings,
    Expression<String>? instructions,
    Expression<int>? prepTimeMinutes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (servings != null) 'servings': servings,
      if (instructions != null) 'instructions': instructions,
      if (prepTimeMinutes != null) 'prep_time_minutes': prepTimeMinutes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FoodRecipesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<int>? servings,
      Value<String>? instructions,
      Value<int>? prepTimeMinutes,
      Value<DateTime>? createdAt}) {
    return FoodRecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      servings: servings ?? this.servings,
      instructions: instructions ?? this.instructions,
      prepTimeMinutes: prepTimeMinutes ?? this.prepTimeMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (prepTimeMinutes.present) {
      map['prep_time_minutes'] = Variable<int>(prepTimeMinutes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodRecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('servings: $servings, ')
          ..write('instructions: $instructions, ')
          ..write('prepTimeMinutes: $prepTimeMinutes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FoodRecipeIngredientsTable extends FoodRecipeIngredients
    with TableInfo<$FoodRecipeIngredientsTable, FoodRecipeIngredient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodRecipeIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
      'recipe_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_recipes (id) ON DELETE CASCADE'));
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
      'food_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_items (id) ON DELETE CASCADE'));
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<int> grams = GeneratedColumn<int>(
      'grams', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, recipeId, foodId, grams];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_recipe_ingredients';
  @override
  VerificationContext validateIntegrity(
      Insertable<FoodRecipeIngredient> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(_foodIdMeta,
          foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta));
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
          _gramsMeta, grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta));
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRecipeIngredient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRecipeIngredient(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recipe_id'])!,
      foodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}food_id'])!,
      grams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grams'])!,
    );
  }

  @override
  $FoodRecipeIngredientsTable createAlias(String alias) {
    return $FoodRecipeIngredientsTable(attachedDatabase, alias);
  }
}

class FoodRecipeIngredient extends DataClass
    implements Insertable<FoodRecipeIngredient> {
  final int id;
  final int recipeId;
  final int foodId;
  final int grams;
  const FoodRecipeIngredient(
      {required this.id,
      required this.recipeId,
      required this.foodId,
      required this.grams});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<int>(recipeId);
    map['food_id'] = Variable<int>(foodId);
    map['grams'] = Variable<int>(grams);
    return map;
  }

  FoodRecipeIngredientsCompanion toCompanion(bool nullToAbsent) {
    return FoodRecipeIngredientsCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      foodId: Value(foodId),
      grams: Value(grams),
    );
  }

  factory FoodRecipeIngredient.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRecipeIngredient(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
      foodId: serializer.fromJson<int>(json['foodId']),
      grams: serializer.fromJson<int>(json['grams']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<int>(recipeId),
      'foodId': serializer.toJson<int>(foodId),
      'grams': serializer.toJson<int>(grams),
    };
  }

  FoodRecipeIngredient copyWith(
          {int? id, int? recipeId, int? foodId, int? grams}) =>
      FoodRecipeIngredient(
        id: id ?? this.id,
        recipeId: recipeId ?? this.recipeId,
        foodId: foodId ?? this.foodId,
        grams: grams ?? this.grams,
      );
  FoodRecipeIngredient copyWithCompanion(FoodRecipeIngredientsCompanion data) {
    return FoodRecipeIngredient(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      grams: data.grams.present ? data.grams.value : this.grams,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRecipeIngredient(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipeId, foodId, grams);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRecipeIngredient &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.foodId == this.foodId &&
          other.grams == this.grams);
}

class FoodRecipeIngredientsCompanion
    extends UpdateCompanion<FoodRecipeIngredient> {
  final Value<int> id;
  final Value<int> recipeId;
  final Value<int> foodId;
  final Value<int> grams;
  const FoodRecipeIngredientsCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.grams = const Value.absent(),
  });
  FoodRecipeIngredientsCompanion.insert({
    this.id = const Value.absent(),
    required int recipeId,
    required int foodId,
    required int grams,
  })  : recipeId = Value(recipeId),
        foodId = Value(foodId),
        grams = Value(grams);
  static Insertable<FoodRecipeIngredient> custom({
    Expression<int>? id,
    Expression<int>? recipeId,
    Expression<int>? foodId,
    Expression<int>? grams,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (foodId != null) 'food_id': foodId,
      if (grams != null) 'grams': grams,
    });
  }

  FoodRecipeIngredientsCompanion copyWith(
      {Value<int>? id,
      Value<int>? recipeId,
      Value<int>? foodId,
      Value<int>? grams}) {
    return FoodRecipeIngredientsCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      foodId: foodId ?? this.foodId,
      grams: grams ?? this.grams,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (grams.present) {
      map['grams'] = Variable<int>(grams.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodRecipeIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams')
          ..write(')'))
        .toString();
  }
}

class $FoodDiaryEntriesTable extends FoodDiaryEntries
    with TableInfo<$FoodDiaryEntriesTable, FoodDiaryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodDiaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mealSlotMeta =
      const VerificationMeta('mealSlot');
  @override
  late final GeneratedColumn<String> mealSlot = GeneratedColumn<String>(
      'meal_slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
      'food_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_items (id) ON DELETE SET NULL'));
  static const VerificationMeta _recipeIdMeta =
      const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
      'recipe_id', aliasedName, true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_recipes (id) ON DELETE SET NULL'));
  static const VerificationMeta _foodNameSnapshotMeta =
      const VerificationMeta('foodNameSnapshot');
  @override
  late final GeneratedColumn<String> foodNameSnapshot = GeneratedColumn<String>(
      'food_name_snapshot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<int> grams = GeneratedColumn<int>(
      'grams', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
      'kcal', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _proteinGX10Meta =
      const VerificationMeta('proteinGX10');
  @override
  late final GeneratedColumn<int> proteinGX10 = GeneratedColumn<int>(
      'protein_g_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _carbsGX10Meta =
      const VerificationMeta('carbsGX10');
  @override
  late final GeneratedColumn<int> carbsGX10 = GeneratedColumn<int>(
      'carbs_g_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fatGX10Meta =
      const VerificationMeta('fatGX10');
  @override
  late final GeneratedColumn<int> fatGX10 = GeneratedColumn<int>(
      'fat_g_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _fiberGX10Meta =
      const VerificationMeta('fiberGX10');
  @override
  late final GeneratedColumn<int> fiberGX10 = GeneratedColumn<int>(
      'fiber_g_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _hasUnknownNutrientsMeta =
      const VerificationMeta('hasUnknownNutrients');
  @override
  late final GeneratedColumn<bool> hasUnknownNutrients = GeneratedColumn<bool>(
      'has_unknown_nutrients', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_unknown_nutrients" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _dataSourceMeta =
      const VerificationMeta('dataSource');
  @override
  late final GeneratedColumn<String> dataSource = GeneratedColumn<String>(
      'data_source', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _confidenceLevelMeta =
      const VerificationMeta('confidenceLevel');
  @override
  late final GeneratedColumn<String> confidenceLevel = GeneratedColumn<String>(
      'confidence_level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('medium'));
  static const VerificationMeta _estimatedKcalMinMeta =
      const VerificationMeta('estimatedKcalMin');
  @override
  late final GeneratedColumn<int> estimatedKcalMin = GeneratedColumn<int>(
      'estimated_kcal_min', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _estimatedKcalMaxMeta =
      const VerificationMeta('estimatedKcalMax');
  @override
  late final GeneratedColumn<int> estimatedKcalMax = GeneratedColumn<int>(
      'estimated_kcal_max', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _loggedAtMeta =
      const VerificationMeta('loggedAt');
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
      'logged_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        mealSlot,
        foodId,
        recipeId,
        foodNameSnapshot,
        grams,
        kcal,
        proteinGX10,
        carbsGX10,
        fatGX10,
        fiberGX10,
        hasUnknownNutrients,
        dataSource,
        confidenceLevel,
        estimatedKcalMin,
        estimatedKcalMax,
        photoPath,
        notes,
        loggedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_diary_entries';
  @override
  VerificationContext validateIntegrity(Insertable<FoodDiaryEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('meal_slot')) {
      context.handle(_mealSlotMeta,
          mealSlot.isAcceptableOrUnknown(data['meal_slot']!, _mealSlotMeta));
    } else if (isInserting) {
      context.missing(_mealSlotMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(_foodIdMeta,
          foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta,
          recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    }
    if (data.containsKey('food_name_snapshot')) {
      context.handle(
          _foodNameSnapshotMeta,
          foodNameSnapshot.isAcceptableOrUnknown(
              data['food_name_snapshot']!, _foodNameSnapshotMeta));
    } else if (isInserting) {
      context.missing(_foodNameSnapshotMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
          _gramsMeta, grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta));
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
          _kcalMeta, kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta));
    }
    if (data.containsKey('protein_g_x10')) {
      context.handle(
          _proteinGX10Meta,
          proteinGX10.isAcceptableOrUnknown(
              data['protein_g_x10']!, _proteinGX10Meta));
    }
    if (data.containsKey('carbs_g_x10')) {
      context.handle(
          _carbsGX10Meta,
          carbsGX10.isAcceptableOrUnknown(
              data['carbs_g_x10']!, _carbsGX10Meta));
    }
    if (data.containsKey('fat_g_x10')) {
      context.handle(_fatGX10Meta,
          fatGX10.isAcceptableOrUnknown(data['fat_g_x10']!, _fatGX10Meta));
    }
    if (data.containsKey('fiber_g_x10')) {
      context.handle(
          _fiberGX10Meta,
          fiberGX10.isAcceptableOrUnknown(
              data['fiber_g_x10']!, _fiberGX10Meta));
    }
    if (data.containsKey('has_unknown_nutrients')) {
      context.handle(
          _hasUnknownNutrientsMeta,
          hasUnknownNutrients.isAcceptableOrUnknown(
              data['has_unknown_nutrients']!, _hasUnknownNutrientsMeta));
    }
    if (data.containsKey('data_source')) {
      context.handle(
          _dataSourceMeta,
          dataSource.isAcceptableOrUnknown(
              data['data_source']!, _dataSourceMeta));
    } else if (isInserting) {
      context.missing(_dataSourceMeta);
    }
    if (data.containsKey('confidence_level')) {
      context.handle(
          _confidenceLevelMeta,
          confidenceLevel.isAcceptableOrUnknown(
              data['confidence_level']!, _confidenceLevelMeta));
    }
    if (data.containsKey('estimated_kcal_min')) {
      context.handle(
          _estimatedKcalMinMeta,
          estimatedKcalMin.isAcceptableOrUnknown(
              data['estimated_kcal_min']!, _estimatedKcalMinMeta));
    }
    if (data.containsKey('estimated_kcal_max')) {
      context.handle(
          _estimatedKcalMaxMeta,
          estimatedKcalMax.isAcceptableOrUnknown(
              data['estimated_kcal_max']!, _estimatedKcalMaxMeta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('logged_at')) {
      context.handle(_loggedAtMeta,
          loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodDiaryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodDiaryEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      mealSlot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meal_slot'])!,
      foodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}food_id']),
      recipeId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recipe_id']),
      foodNameSnapshot: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}food_name_snapshot'])!,
      grams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grams'])!,
      kcal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}kcal']),
      proteinGX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}protein_g_x10']),
      carbsGX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}carbs_g_x10']),
      fatGX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fat_g_x10']),
      fiberGX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fiber_g_x10']),
      hasUnknownNutrients: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}has_unknown_nutrients'])!,
      dataSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_source'])!,
      confidenceLevel: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}confidence_level'])!,
      estimatedKcalMin: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}estimated_kcal_min']),
      estimatedKcalMax: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}estimated_kcal_max']),
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      loggedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}logged_at'])!,
    );
  }

  @override
  $FoodDiaryEntriesTable createAlias(String alias) {
    return $FoodDiaryEntriesTable(attachedDatabase, alias);
  }
}

class FoodDiaryEntry extends DataClass implements Insertable<FoodDiaryEntry> {
  final int id;
  final String dateKey;
  final String mealSlot;
  final int? foodId;
  final int? recipeId;
  final String foodNameSnapshot;
  final int grams;
  final int? kcal;
  final int? proteinGX10;
  final int? carbsGX10;
  final int? fatGX10;
  final int? fiberGX10;
  final bool hasUnknownNutrients;
  final String dataSource;
  final String confidenceLevel;
  final int? estimatedKcalMin;
  final int? estimatedKcalMax;
  final String? photoPath;
  final String notes;
  final DateTime loggedAt;
  const FoodDiaryEntry(
      {required this.id,
      required this.dateKey,
      required this.mealSlot,
      this.foodId,
      this.recipeId,
      required this.foodNameSnapshot,
      required this.grams,
      this.kcal,
      this.proteinGX10,
      this.carbsGX10,
      this.fatGX10,
      this.fiberGX10,
      required this.hasUnknownNutrients,
      required this.dataSource,
      required this.confidenceLevel,
      this.estimatedKcalMin,
      this.estimatedKcalMax,
      this.photoPath,
      required this.notes,
      required this.loggedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['meal_slot'] = Variable<String>(mealSlot);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<int>(foodId);
    }
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<int>(recipeId);
    }
    map['food_name_snapshot'] = Variable<String>(foodNameSnapshot);
    map['grams'] = Variable<int>(grams);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<int>(kcal);
    }
    if (!nullToAbsent || proteinGX10 != null) {
      map['protein_g_x10'] = Variable<int>(proteinGX10);
    }
    if (!nullToAbsent || carbsGX10 != null) {
      map['carbs_g_x10'] = Variable<int>(carbsGX10);
    }
    if (!nullToAbsent || fatGX10 != null) {
      map['fat_g_x10'] = Variable<int>(fatGX10);
    }
    if (!nullToAbsent || fiberGX10 != null) {
      map['fiber_g_x10'] = Variable<int>(fiberGX10);
    }
    map['has_unknown_nutrients'] = Variable<bool>(hasUnknownNutrients);
    map['data_source'] = Variable<String>(dataSource);
    map['confidence_level'] = Variable<String>(confidenceLevel);
    if (!nullToAbsent || estimatedKcalMin != null) {
      map['estimated_kcal_min'] = Variable<int>(estimatedKcalMin);
    }
    if (!nullToAbsent || estimatedKcalMax != null) {
      map['estimated_kcal_max'] = Variable<int>(estimatedKcalMax);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['notes'] = Variable<String>(notes);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    return map;
  }

  FoodDiaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return FoodDiaryEntriesCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      mealSlot: Value(mealSlot),
      foodId:
          foodId == null && nullToAbsent ? const Value.absent() : Value(foodId),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      foodNameSnapshot: Value(foodNameSnapshot),
      grams: Value(grams),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      proteinGX10: proteinGX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinGX10),
      carbsGX10: carbsGX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsGX10),
      fatGX10: fatGX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(fatGX10),
      fiberGX10: fiberGX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberGX10),
      hasUnknownNutrients: Value(hasUnknownNutrients),
      dataSource: Value(dataSource),
      confidenceLevel: Value(confidenceLevel),
      estimatedKcalMin: estimatedKcalMin == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedKcalMin),
      estimatedKcalMax: estimatedKcalMax == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedKcalMax),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      notes: Value(notes),
      loggedAt: Value(loggedAt),
    );
  }

  factory FoodDiaryEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodDiaryEntry(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      mealSlot: serializer.fromJson<String>(json['mealSlot']),
      foodId: serializer.fromJson<int?>(json['foodId']),
      recipeId: serializer.fromJson<int?>(json['recipeId']),
      foodNameSnapshot: serializer.fromJson<String>(json['foodNameSnapshot']),
      grams: serializer.fromJson<int>(json['grams']),
      kcal: serializer.fromJson<int?>(json['kcal']),
      proteinGX10: serializer.fromJson<int?>(json['proteinGX10']),
      carbsGX10: serializer.fromJson<int?>(json['carbsGX10']),
      fatGX10: serializer.fromJson<int?>(json['fatGX10']),
      fiberGX10: serializer.fromJson<int?>(json['fiberGX10']),
      hasUnknownNutrients:
          serializer.fromJson<bool>(json['hasUnknownNutrients']),
      dataSource: serializer.fromJson<String>(json['dataSource']),
      confidenceLevel: serializer.fromJson<String>(json['confidenceLevel']),
      estimatedKcalMin: serializer.fromJson<int?>(json['estimatedKcalMin']),
      estimatedKcalMax: serializer.fromJson<int?>(json['estimatedKcalMax']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      notes: serializer.fromJson<String>(json['notes']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'mealSlot': serializer.toJson<String>(mealSlot),
      'foodId': serializer.toJson<int?>(foodId),
      'recipeId': serializer.toJson<int?>(recipeId),
      'foodNameSnapshot': serializer.toJson<String>(foodNameSnapshot),
      'grams': serializer.toJson<int>(grams),
      'kcal': serializer.toJson<int?>(kcal),
      'proteinGX10': serializer.toJson<int?>(proteinGX10),
      'carbsGX10': serializer.toJson<int?>(carbsGX10),
      'fatGX10': serializer.toJson<int?>(fatGX10),
      'fiberGX10': serializer.toJson<int?>(fiberGX10),
      'hasUnknownNutrients': serializer.toJson<bool>(hasUnknownNutrients),
      'dataSource': serializer.toJson<String>(dataSource),
      'confidenceLevel': serializer.toJson<String>(confidenceLevel),
      'estimatedKcalMin': serializer.toJson<int?>(estimatedKcalMin),
      'estimatedKcalMax': serializer.toJson<int?>(estimatedKcalMax),
      'photoPath': serializer.toJson<String?>(photoPath),
      'notes': serializer.toJson<String>(notes),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
    };
  }

  FoodDiaryEntry copyWith(
          {int? id,
          String? dateKey,
          String? mealSlot,
          Value<int?> foodId = const Value.absent(),
          Value<int?> recipeId = const Value.absent(),
          String? foodNameSnapshot,
          int? grams,
          Value<int?> kcal = const Value.absent(),
          Value<int?> proteinGX10 = const Value.absent(),
          Value<int?> carbsGX10 = const Value.absent(),
          Value<int?> fatGX10 = const Value.absent(),
          Value<int?> fiberGX10 = const Value.absent(),
          bool? hasUnknownNutrients,
          String? dataSource,
          String? confidenceLevel,
          Value<int?> estimatedKcalMin = const Value.absent(),
          Value<int?> estimatedKcalMax = const Value.absent(),
          Value<String?> photoPath = const Value.absent(),
          String? notes,
          DateTime? loggedAt}) =>
      FoodDiaryEntry(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        mealSlot: mealSlot ?? this.mealSlot,
        foodId: foodId.present ? foodId.value : this.foodId,
        recipeId: recipeId.present ? recipeId.value : this.recipeId,
        foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
        grams: grams ?? this.grams,
        kcal: kcal.present ? kcal.value : this.kcal,
        proteinGX10: proteinGX10.present ? proteinGX10.value : this.proteinGX10,
        carbsGX10: carbsGX10.present ? carbsGX10.value : this.carbsGX10,
        fatGX10: fatGX10.present ? fatGX10.value : this.fatGX10,
        fiberGX10: fiberGX10.present ? fiberGX10.value : this.fiberGX10,
        hasUnknownNutrients: hasUnknownNutrients ?? this.hasUnknownNutrients,
        dataSource: dataSource ?? this.dataSource,
        confidenceLevel: confidenceLevel ?? this.confidenceLevel,
        estimatedKcalMin: estimatedKcalMin.present
            ? estimatedKcalMin.value
            : this.estimatedKcalMin,
        estimatedKcalMax: estimatedKcalMax.present
            ? estimatedKcalMax.value
            : this.estimatedKcalMax,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        notes: notes ?? this.notes,
        loggedAt: loggedAt ?? this.loggedAt,
      );
  FoodDiaryEntry copyWithCompanion(FoodDiaryEntriesCompanion data) {
    return FoodDiaryEntry(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      mealSlot: data.mealSlot.present ? data.mealSlot.value : this.mealSlot,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      foodNameSnapshot: data.foodNameSnapshot.present
          ? data.foodNameSnapshot.value
          : this.foodNameSnapshot,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinGX10:
          data.proteinGX10.present ? data.proteinGX10.value : this.proteinGX10,
      carbsGX10: data.carbsGX10.present ? data.carbsGX10.value : this.carbsGX10,
      fatGX10: data.fatGX10.present ? data.fatGX10.value : this.fatGX10,
      fiberGX10: data.fiberGX10.present ? data.fiberGX10.value : this.fiberGX10,
      hasUnknownNutrients: data.hasUnknownNutrients.present
          ? data.hasUnknownNutrients.value
          : this.hasUnknownNutrients,
      dataSource:
          data.dataSource.present ? data.dataSource.value : this.dataSource,
      confidenceLevel: data.confidenceLevel.present
          ? data.confidenceLevel.value
          : this.confidenceLevel,
      estimatedKcalMin: data.estimatedKcalMin.present
          ? data.estimatedKcalMin.value
          : this.estimatedKcalMin,
      estimatedKcalMax: data.estimatedKcalMax.present
          ? data.estimatedKcalMax.value
          : this.estimatedKcalMax,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodDiaryEntry(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('foodId: $foodId, ')
          ..write('recipeId: $recipeId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinGX10: $proteinGX10, ')
          ..write('carbsGX10: $carbsGX10, ')
          ..write('fatGX10: $fatGX10, ')
          ..write('fiberGX10: $fiberGX10, ')
          ..write('hasUnknownNutrients: $hasUnknownNutrients, ')
          ..write('dataSource: $dataSource, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('estimatedKcalMin: $estimatedKcalMin, ')
          ..write('estimatedKcalMax: $estimatedKcalMax, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      mealSlot,
      foodId,
      recipeId,
      foodNameSnapshot,
      grams,
      kcal,
      proteinGX10,
      carbsGX10,
      fatGX10,
      fiberGX10,
      hasUnknownNutrients,
      dataSource,
      confidenceLevel,
      estimatedKcalMin,
      estimatedKcalMax,
      photoPath,
      notes,
      loggedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodDiaryEntry &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.mealSlot == this.mealSlot &&
          other.foodId == this.foodId &&
          other.recipeId == this.recipeId &&
          other.foodNameSnapshot == this.foodNameSnapshot &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.proteinGX10 == this.proteinGX10 &&
          other.carbsGX10 == this.carbsGX10 &&
          other.fatGX10 == this.fatGX10 &&
          other.fiberGX10 == this.fiberGX10 &&
          other.hasUnknownNutrients == this.hasUnknownNutrients &&
          other.dataSource == this.dataSource &&
          other.confidenceLevel == this.confidenceLevel &&
          other.estimatedKcalMin == this.estimatedKcalMin &&
          other.estimatedKcalMax == this.estimatedKcalMax &&
          other.photoPath == this.photoPath &&
          other.notes == this.notes &&
          other.loggedAt == this.loggedAt);
}

class FoodDiaryEntriesCompanion extends UpdateCompanion<FoodDiaryEntry> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<String> mealSlot;
  final Value<int?> foodId;
  final Value<int?> recipeId;
  final Value<String> foodNameSnapshot;
  final Value<int> grams;
  final Value<int?> kcal;
  final Value<int?> proteinGX10;
  final Value<int?> carbsGX10;
  final Value<int?> fatGX10;
  final Value<int?> fiberGX10;
  final Value<bool> hasUnknownNutrients;
  final Value<String> dataSource;
  final Value<String> confidenceLevel;
  final Value<int?> estimatedKcalMin;
  final Value<int?> estimatedKcalMax;
  final Value<String?> photoPath;
  final Value<String> notes;
  final Value<DateTime> loggedAt;
  const FoodDiaryEntriesCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.mealSlot = const Value.absent(),
    this.foodId = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.foodNameSnapshot = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinGX10 = const Value.absent(),
    this.carbsGX10 = const Value.absent(),
    this.fatGX10 = const Value.absent(),
    this.fiberGX10 = const Value.absent(),
    this.hasUnknownNutrients = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.confidenceLevel = const Value.absent(),
    this.estimatedKcalMin = const Value.absent(),
    this.estimatedKcalMax = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.loggedAt = const Value.absent(),
  });
  FoodDiaryEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required String mealSlot,
    this.foodId = const Value.absent(),
    this.recipeId = const Value.absent(),
    required String foodNameSnapshot,
    required int grams,
    this.kcal = const Value.absent(),
    this.proteinGX10 = const Value.absent(),
    this.carbsGX10 = const Value.absent(),
    this.fatGX10 = const Value.absent(),
    this.fiberGX10 = const Value.absent(),
    this.hasUnknownNutrients = const Value.absent(),
    required String dataSource,
    this.confidenceLevel = const Value.absent(),
    this.estimatedKcalMin = const Value.absent(),
    this.estimatedKcalMax = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.loggedAt = const Value.absent(),
  })  : dateKey = Value(dateKey),
        mealSlot = Value(mealSlot),
        foodNameSnapshot = Value(foodNameSnapshot),
        grams = Value(grams),
        dataSource = Value(dataSource);
  static Insertable<FoodDiaryEntry> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<String>? mealSlot,
    Expression<int>? foodId,
    Expression<int>? recipeId,
    Expression<String>? foodNameSnapshot,
    Expression<int>? grams,
    Expression<int>? kcal,
    Expression<int>? proteinGX10,
    Expression<int>? carbsGX10,
    Expression<int>? fatGX10,
    Expression<int>? fiberGX10,
    Expression<bool>? hasUnknownNutrients,
    Expression<String>? dataSource,
    Expression<String>? confidenceLevel,
    Expression<int>? estimatedKcalMin,
    Expression<int>? estimatedKcalMax,
    Expression<String>? photoPath,
    Expression<String>? notes,
    Expression<DateTime>? loggedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (mealSlot != null) 'meal_slot': mealSlot,
      if (foodId != null) 'food_id': foodId,
      if (recipeId != null) 'recipe_id': recipeId,
      if (foodNameSnapshot != null) 'food_name_snapshot': foodNameSnapshot,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (proteinGX10 != null) 'protein_g_x10': proteinGX10,
      if (carbsGX10 != null) 'carbs_g_x10': carbsGX10,
      if (fatGX10 != null) 'fat_g_x10': fatGX10,
      if (fiberGX10 != null) 'fiber_g_x10': fiberGX10,
      if (hasUnknownNutrients != null)
        'has_unknown_nutrients': hasUnknownNutrients,
      if (dataSource != null) 'data_source': dataSource,
      if (confidenceLevel != null) 'confidence_level': confidenceLevel,
      if (estimatedKcalMin != null) 'estimated_kcal_min': estimatedKcalMin,
      if (estimatedKcalMax != null) 'estimated_kcal_max': estimatedKcalMax,
      if (photoPath != null) 'photo_path': photoPath,
      if (notes != null) 'notes': notes,
      if (loggedAt != null) 'logged_at': loggedAt,
    });
  }

  FoodDiaryEntriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<String>? mealSlot,
      Value<int?>? foodId,
      Value<int?>? recipeId,
      Value<String>? foodNameSnapshot,
      Value<int>? grams,
      Value<int?>? kcal,
      Value<int?>? proteinGX10,
      Value<int?>? carbsGX10,
      Value<int?>? fatGX10,
      Value<int?>? fiberGX10,
      Value<bool>? hasUnknownNutrients,
      Value<String>? dataSource,
      Value<String>? confidenceLevel,
      Value<int?>? estimatedKcalMin,
      Value<int?>? estimatedKcalMax,
      Value<String?>? photoPath,
      Value<String>? notes,
      Value<DateTime>? loggedAt}) {
    return FoodDiaryEntriesCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      mealSlot: mealSlot ?? this.mealSlot,
      foodId: foodId ?? this.foodId,
      recipeId: recipeId ?? this.recipeId,
      foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      proteinGX10: proteinGX10 ?? this.proteinGX10,
      carbsGX10: carbsGX10 ?? this.carbsGX10,
      fatGX10: fatGX10 ?? this.fatGX10,
      fiberGX10: fiberGX10 ?? this.fiberGX10,
      hasUnknownNutrients: hasUnknownNutrients ?? this.hasUnknownNutrients,
      dataSource: dataSource ?? this.dataSource,
      confidenceLevel: confidenceLevel ?? this.confidenceLevel,
      estimatedKcalMin: estimatedKcalMin ?? this.estimatedKcalMin,
      estimatedKcalMax: estimatedKcalMax ?? this.estimatedKcalMax,
      photoPath: photoPath ?? this.photoPath,
      notes: notes ?? this.notes,
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (mealSlot.present) {
      map['meal_slot'] = Variable<String>(mealSlot.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (foodNameSnapshot.present) {
      map['food_name_snapshot'] = Variable<String>(foodNameSnapshot.value);
    }
    if (grams.present) {
      map['grams'] = Variable<int>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (proteinGX10.present) {
      map['protein_g_x10'] = Variable<int>(proteinGX10.value);
    }
    if (carbsGX10.present) {
      map['carbs_g_x10'] = Variable<int>(carbsGX10.value);
    }
    if (fatGX10.present) {
      map['fat_g_x10'] = Variable<int>(fatGX10.value);
    }
    if (fiberGX10.present) {
      map['fiber_g_x10'] = Variable<int>(fiberGX10.value);
    }
    if (hasUnknownNutrients.present) {
      map['has_unknown_nutrients'] = Variable<bool>(hasUnknownNutrients.value);
    }
    if (dataSource.present) {
      map['data_source'] = Variable<String>(dataSource.value);
    }
    if (confidenceLevel.present) {
      map['confidence_level'] = Variable<String>(confidenceLevel.value);
    }
    if (estimatedKcalMin.present) {
      map['estimated_kcal_min'] = Variable<int>(estimatedKcalMin.value);
    }
    if (estimatedKcalMax.present) {
      map['estimated_kcal_max'] = Variable<int>(estimatedKcalMax.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodDiaryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('foodId: $foodId, ')
          ..write('recipeId: $recipeId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('proteinGX10: $proteinGX10, ')
          ..write('carbsGX10: $carbsGX10, ')
          ..write('fatGX10: $fatGX10, ')
          ..write('fiberGX10: $fiberGX10, ')
          ..write('hasUnknownNutrients: $hasUnknownNutrients, ')
          ..write('dataSource: $dataSource, ')
          ..write('confidenceLevel: $confidenceLevel, ')
          ..write('estimatedKcalMin: $estimatedKcalMin, ')
          ..write('estimatedKcalMax: $estimatedKcalMax, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }
}

class $MealPlanEntriesTable extends MealPlanEntries
    with TableInfo<$MealPlanEntriesTable, MealPlanEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPlanEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _mealSlotMeta =
      const VerificationMeta('mealSlot');
  @override
  late final GeneratedColumn<String> mealSlot = GeneratedColumn<String>(
      'meal_slot', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
      'food_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES food_items (id) ON DELETE CASCADE'));
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<int> grams = GeneratedColumn<int>(
      'grams', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _estimatedCostIdrMeta =
      const VerificationMeta('estimatedCostIdr');
  @override
  late final GeneratedColumn<int> estimatedCostIdr = GeneratedColumn<int>(
      'estimated_cost_idr', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _plannedKcalMeta =
      const VerificationMeta('plannedKcal');
  @override
  late final GeneratedColumn<int> plannedKcal = GeneratedColumn<int>(
      'planned_kcal', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _plannedProteinGMeta =
      const VerificationMeta('plannedProteinG');
  @override
  late final GeneratedColumn<int> plannedProteinG = GeneratedColumn<int>(
      'planned_protein_g', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _replacedFromFoodNameMeta =
      const VerificationMeta('replacedFromFoodName');
  @override
  late final GeneratedColumn<String> replacedFromFoodName =
      GeneratedColumn<String>('replaced_from_food_name', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        mealSlot,
        foodId,
        grams,
        estimatedCostIdr,
        plannedKcal,
        plannedProteinG,
        replacedFromFoodName,
        notes,
        isCompleted
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_plan_entries';
  @override
  VerificationContext validateIntegrity(Insertable<MealPlanEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('meal_slot')) {
      context.handle(_mealSlotMeta,
          mealSlot.isAcceptableOrUnknown(data['meal_slot']!, _mealSlotMeta));
    } else if (isInserting) {
      context.missing(_mealSlotMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(_foodIdMeta,
          foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta));
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
          _gramsMeta, grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta));
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('estimated_cost_idr')) {
      context.handle(
          _estimatedCostIdrMeta,
          estimatedCostIdr.isAcceptableOrUnknown(
              data['estimated_cost_idr']!, _estimatedCostIdrMeta));
    }
    if (data.containsKey('planned_kcal')) {
      context.handle(
          _plannedKcalMeta,
          plannedKcal.isAcceptableOrUnknown(
              data['planned_kcal']!, _plannedKcalMeta));
    }
    if (data.containsKey('planned_protein_g')) {
      context.handle(
          _plannedProteinGMeta,
          plannedProteinG.isAcceptableOrUnknown(
              data['planned_protein_g']!, _plannedProteinGMeta));
    }
    if (data.containsKey('replaced_from_food_name')) {
      context.handle(
          _replacedFromFoodNameMeta,
          replacedFromFoodName.isAcceptableOrUnknown(
              data['replaced_from_food_name']!, _replacedFromFoodNameMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPlanEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPlanEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      mealSlot: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}meal_slot'])!,
      foodId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}food_id'])!,
      grams: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}grams'])!,
      estimatedCostIdr: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}estimated_cost_idr']),
      plannedKcal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}planned_kcal']),
      plannedProteinG: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}planned_protein_g']),
      replacedFromFoodName: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}replaced_from_food_name']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
    );
  }

  @override
  $MealPlanEntriesTable createAlias(String alias) {
    return $MealPlanEntriesTable(attachedDatabase, alias);
  }
}

class MealPlanEntry extends DataClass implements Insertable<MealPlanEntry> {
  final int id;
  final String dateKey;
  final String mealSlot;
  final int foodId;
  final int grams;
  final int? estimatedCostIdr;
  final int? plannedKcal;
  final int? plannedProteinG;
  final String? replacedFromFoodName;
  final String notes;
  final bool isCompleted;
  const MealPlanEntry(
      {required this.id,
      required this.dateKey,
      required this.mealSlot,
      required this.foodId,
      required this.grams,
      this.estimatedCostIdr,
      this.plannedKcal,
      this.plannedProteinG,
      this.replacedFromFoodName,
      required this.notes,
      required this.isCompleted});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['meal_slot'] = Variable<String>(mealSlot);
    map['food_id'] = Variable<int>(foodId);
    map['grams'] = Variable<int>(grams);
    if (!nullToAbsent || estimatedCostIdr != null) {
      map['estimated_cost_idr'] = Variable<int>(estimatedCostIdr);
    }
    if (!nullToAbsent || plannedKcal != null) {
      map['planned_kcal'] = Variable<int>(plannedKcal);
    }
    if (!nullToAbsent || plannedProteinG != null) {
      map['planned_protein_g'] = Variable<int>(plannedProteinG);
    }
    if (!nullToAbsent || replacedFromFoodName != null) {
      map['replaced_from_food_name'] = Variable<String>(replacedFromFoodName);
    }
    map['notes'] = Variable<String>(notes);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  MealPlanEntriesCompanion toCompanion(bool nullToAbsent) {
    return MealPlanEntriesCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      mealSlot: Value(mealSlot),
      foodId: Value(foodId),
      grams: Value(grams),
      estimatedCostIdr: estimatedCostIdr == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedCostIdr),
      plannedKcal: plannedKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedKcal),
      plannedProteinG: plannedProteinG == null && nullToAbsent
          ? const Value.absent()
          : Value(plannedProteinG),
      replacedFromFoodName: replacedFromFoodName == null && nullToAbsent
          ? const Value.absent()
          : Value(replacedFromFoodName),
      notes: Value(notes),
      isCompleted: Value(isCompleted),
    );
  }

  factory MealPlanEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPlanEntry(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      mealSlot: serializer.fromJson<String>(json['mealSlot']),
      foodId: serializer.fromJson<int>(json['foodId']),
      grams: serializer.fromJson<int>(json['grams']),
      estimatedCostIdr: serializer.fromJson<int?>(json['estimatedCostIdr']),
      plannedKcal: serializer.fromJson<int?>(json['plannedKcal']),
      plannedProteinG: serializer.fromJson<int?>(json['plannedProteinG']),
      replacedFromFoodName:
          serializer.fromJson<String?>(json['replacedFromFoodName']),
      notes: serializer.fromJson<String>(json['notes']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'mealSlot': serializer.toJson<String>(mealSlot),
      'foodId': serializer.toJson<int>(foodId),
      'grams': serializer.toJson<int>(grams),
      'estimatedCostIdr': serializer.toJson<int?>(estimatedCostIdr),
      'plannedKcal': serializer.toJson<int?>(plannedKcal),
      'plannedProteinG': serializer.toJson<int?>(plannedProteinG),
      'replacedFromFoodName': serializer.toJson<String?>(replacedFromFoodName),
      'notes': serializer.toJson<String>(notes),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  MealPlanEntry copyWith(
          {int? id,
          String? dateKey,
          String? mealSlot,
          int? foodId,
          int? grams,
          Value<int?> estimatedCostIdr = const Value.absent(),
          Value<int?> plannedKcal = const Value.absent(),
          Value<int?> plannedProteinG = const Value.absent(),
          Value<String?> replacedFromFoodName = const Value.absent(),
          String? notes,
          bool? isCompleted}) =>
      MealPlanEntry(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        mealSlot: mealSlot ?? this.mealSlot,
        foodId: foodId ?? this.foodId,
        grams: grams ?? this.grams,
        estimatedCostIdr: estimatedCostIdr.present
            ? estimatedCostIdr.value
            : this.estimatedCostIdr,
        plannedKcal: plannedKcal.present ? plannedKcal.value : this.plannedKcal,
        plannedProteinG: plannedProteinG.present
            ? plannedProteinG.value
            : this.plannedProteinG,
        replacedFromFoodName: replacedFromFoodName.present
            ? replacedFromFoodName.value
            : this.replacedFromFoodName,
        notes: notes ?? this.notes,
        isCompleted: isCompleted ?? this.isCompleted,
      );
  MealPlanEntry copyWithCompanion(MealPlanEntriesCompanion data) {
    return MealPlanEntry(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      mealSlot: data.mealSlot.present ? data.mealSlot.value : this.mealSlot,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      grams: data.grams.present ? data.grams.value : this.grams,
      estimatedCostIdr: data.estimatedCostIdr.present
          ? data.estimatedCostIdr.value
          : this.estimatedCostIdr,
      plannedKcal:
          data.plannedKcal.present ? data.plannedKcal.value : this.plannedKcal,
      plannedProteinG: data.plannedProteinG.present
          ? data.plannedProteinG.value
          : this.plannedProteinG,
      replacedFromFoodName: data.replacedFromFoodName.present
          ? data.replacedFromFoodName.value
          : this.replacedFromFoodName,
      notes: data.notes.present ? data.notes.value : this.notes,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntry(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams, ')
          ..write('estimatedCostIdr: $estimatedCostIdr, ')
          ..write('plannedKcal: $plannedKcal, ')
          ..write('plannedProteinG: $plannedProteinG, ')
          ..write('replacedFromFoodName: $replacedFromFoodName, ')
          ..write('notes: $notes, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      mealSlot,
      foodId,
      grams,
      estimatedCostIdr,
      plannedKcal,
      plannedProteinG,
      replacedFromFoodName,
      notes,
      isCompleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPlanEntry &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.mealSlot == this.mealSlot &&
          other.foodId == this.foodId &&
          other.grams == this.grams &&
          other.estimatedCostIdr == this.estimatedCostIdr &&
          other.plannedKcal == this.plannedKcal &&
          other.plannedProteinG == this.plannedProteinG &&
          other.replacedFromFoodName == this.replacedFromFoodName &&
          other.notes == this.notes &&
          other.isCompleted == this.isCompleted);
}

class MealPlanEntriesCompanion extends UpdateCompanion<MealPlanEntry> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<String> mealSlot;
  final Value<int> foodId;
  final Value<int> grams;
  final Value<int?> estimatedCostIdr;
  final Value<int?> plannedKcal;
  final Value<int?> plannedProteinG;
  final Value<String?> replacedFromFoodName;
  final Value<String> notes;
  final Value<bool> isCompleted;
  const MealPlanEntriesCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.mealSlot = const Value.absent(),
    this.foodId = const Value.absent(),
    this.grams = const Value.absent(),
    this.estimatedCostIdr = const Value.absent(),
    this.plannedKcal = const Value.absent(),
    this.plannedProteinG = const Value.absent(),
    this.replacedFromFoodName = const Value.absent(),
    this.notes = const Value.absent(),
    this.isCompleted = const Value.absent(),
  });
  MealPlanEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required String mealSlot,
    required int foodId,
    required int grams,
    this.estimatedCostIdr = const Value.absent(),
    this.plannedKcal = const Value.absent(),
    this.plannedProteinG = const Value.absent(),
    this.replacedFromFoodName = const Value.absent(),
    this.notes = const Value.absent(),
    this.isCompleted = const Value.absent(),
  })  : dateKey = Value(dateKey),
        mealSlot = Value(mealSlot),
        foodId = Value(foodId),
        grams = Value(grams);
  static Insertable<MealPlanEntry> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<String>? mealSlot,
    Expression<int>? foodId,
    Expression<int>? grams,
    Expression<int>? estimatedCostIdr,
    Expression<int>? plannedKcal,
    Expression<int>? plannedProteinG,
    Expression<String>? replacedFromFoodName,
    Expression<String>? notes,
    Expression<bool>? isCompleted,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (mealSlot != null) 'meal_slot': mealSlot,
      if (foodId != null) 'food_id': foodId,
      if (grams != null) 'grams': grams,
      if (estimatedCostIdr != null) 'estimated_cost_idr': estimatedCostIdr,
      if (plannedKcal != null) 'planned_kcal': plannedKcal,
      if (plannedProteinG != null) 'planned_protein_g': plannedProteinG,
      if (replacedFromFoodName != null)
        'replaced_from_food_name': replacedFromFoodName,
      if (notes != null) 'notes': notes,
      if (isCompleted != null) 'is_completed': isCompleted,
    });
  }

  MealPlanEntriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<String>? mealSlot,
      Value<int>? foodId,
      Value<int>? grams,
      Value<int?>? estimatedCostIdr,
      Value<int?>? plannedKcal,
      Value<int?>? plannedProteinG,
      Value<String?>? replacedFromFoodName,
      Value<String>? notes,
      Value<bool>? isCompleted}) {
    return MealPlanEntriesCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      mealSlot: mealSlot ?? this.mealSlot,
      foodId: foodId ?? this.foodId,
      grams: grams ?? this.grams,
      estimatedCostIdr: estimatedCostIdr ?? this.estimatedCostIdr,
      plannedKcal: plannedKcal ?? this.plannedKcal,
      plannedProteinG: plannedProteinG ?? this.plannedProteinG,
      replacedFromFoodName: replacedFromFoodName ?? this.replacedFromFoodName,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (mealSlot.present) {
      map['meal_slot'] = Variable<String>(mealSlot.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (grams.present) {
      map['grams'] = Variable<int>(grams.value);
    }
    if (estimatedCostIdr.present) {
      map['estimated_cost_idr'] = Variable<int>(estimatedCostIdr.value);
    }
    if (plannedKcal.present) {
      map['planned_kcal'] = Variable<int>(plannedKcal.value);
    }
    if (plannedProteinG.present) {
      map['planned_protein_g'] = Variable<int>(plannedProteinG.value);
    }
    if (replacedFromFoodName.present) {
      map['replaced_from_food_name'] =
          Variable<String>(replacedFromFoodName.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntriesCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('foodId: $foodId, ')
          ..write('grams: $grams, ')
          ..write('estimatedCostIdr: $estimatedCostIdr, ')
          ..write('plannedKcal: $plannedKcal, ')
          ..write('plannedProteinG: $plannedProteinG, ')
          ..write('replacedFromFoodName: $replacedFromFoodName, ')
          ..write('notes: $notes, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, Exercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _muscleGroupMeta =
      const VerificationMeta('muscleGroup');
  @override
  late final GeneratedColumn<String> muscleGroup = GeneratedColumn<String>(
      'muscle_group', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _secondaryMusclesMeta =
      const VerificationMeta('secondaryMuscles');
  @override
  late final GeneratedColumn<String> secondaryMuscles = GeneratedColumn<String>(
      'secondary_muscles', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
      'mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _equipmentMeta =
      const VerificationMeta('equipment');
  @override
  late final GeneratedColumn<String> equipment = GeneratedColumn<String>(
      'equipment', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<String> level = GeneratedColumn<String>(
      'level', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('beginner'));
  static const VerificationMeta _stepsJsonMeta =
      const VerificationMeta('stepsJson');
  @override
  late final GeneratedColumn<String> stepsJson = GeneratedColumn<String>(
      'steps_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _commonMistakesMeta =
      const VerificationMeta('commonMistakes');
  @override
  late final GeneratedColumn<String> commonMistakes = GeneratedColumn<String>(
      'common_mistakes', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _safetyWarningMeta =
      const VerificationMeta('safetyWarning');
  @override
  late final GeneratedColumn<String> safetyWarning = GeneratedColumn<String>(
      'safety_warning', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _alternativesJsonMeta =
      const VerificationMeta('alternativesJson');
  @override
  late final GeneratedColumn<String> alternativesJson = GeneratedColumn<String>(
      'alternatives_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _startImageAssetMeta =
      const VerificationMeta('startImageAsset');
  @override
  late final GeneratedColumn<String> startImageAsset = GeneratedColumn<String>(
      'start_image_asset', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _endImageAssetMeta =
      const VerificationMeta('endImageAsset');
  @override
  late final GeneratedColumn<String> endImageAsset = GeneratedColumn<String>(
      'end_image_asset', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _imageAccessibilityDescMeta =
      const VerificationMeta('imageAccessibilityDesc');
  @override
  late final GeneratedColumn<String> imageAccessibilityDesc =
      GeneratedColumn<String>('image_accessibility_desc', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hasFullMediaMeta =
      const VerificationMeta('hasFullMedia');
  @override
  late final GeneratedColumn<bool> hasFullMedia = GeneratedColumn<bool>(
      'has_full_media', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_full_media" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _isFavoriteMeta =
      const VerificationMeta('isFavorite');
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
      'is_favorite', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_favorite" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        slug,
        name,
        muscleGroup,
        secondaryMuscles,
        mode,
        equipment,
        level,
        stepsJson,
        commonMistakes,
        safetyWarning,
        alternativesJson,
        startImageAsset,
        endImageAsset,
        imageAccessibilityDesc,
        hasFullMedia,
        isFavorite
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(Insertable<Exercise> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('muscle_group')) {
      context.handle(
          _muscleGroupMeta,
          muscleGroup.isAcceptableOrUnknown(
              data['muscle_group']!, _muscleGroupMeta));
    } else if (isInserting) {
      context.missing(_muscleGroupMeta);
    }
    if (data.containsKey('secondary_muscles')) {
      context.handle(
          _secondaryMusclesMeta,
          secondaryMuscles.isAcceptableOrUnknown(
              data['secondary_muscles']!, _secondaryMusclesMeta));
    }
    if (data.containsKey('mode')) {
      context.handle(
          _modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('equipment')) {
      context.handle(_equipmentMeta,
          equipment.isAcceptableOrUnknown(data['equipment']!, _equipmentMeta));
    } else if (isInserting) {
      context.missing(_equipmentMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
          _levelMeta, level.isAcceptableOrUnknown(data['level']!, _levelMeta));
    }
    if (data.containsKey('steps_json')) {
      context.handle(_stepsJsonMeta,
          stepsJson.isAcceptableOrUnknown(data['steps_json']!, _stepsJsonMeta));
    } else if (isInserting) {
      context.missing(_stepsJsonMeta);
    }
    if (data.containsKey('common_mistakes')) {
      context.handle(
          _commonMistakesMeta,
          commonMistakes.isAcceptableOrUnknown(
              data['common_mistakes']!, _commonMistakesMeta));
    } else if (isInserting) {
      context.missing(_commonMistakesMeta);
    }
    if (data.containsKey('safety_warning')) {
      context.handle(
          _safetyWarningMeta,
          safetyWarning.isAcceptableOrUnknown(
              data['safety_warning']!, _safetyWarningMeta));
    } else if (isInserting) {
      context.missing(_safetyWarningMeta);
    }
    if (data.containsKey('alternatives_json')) {
      context.handle(
          _alternativesJsonMeta,
          alternativesJson.isAcceptableOrUnknown(
              data['alternatives_json']!, _alternativesJsonMeta));
    }
    if (data.containsKey('start_image_asset')) {
      context.handle(
          _startImageAssetMeta,
          startImageAsset.isAcceptableOrUnknown(
              data['start_image_asset']!, _startImageAssetMeta));
    }
    if (data.containsKey('end_image_asset')) {
      context.handle(
          _endImageAssetMeta,
          endImageAsset.isAcceptableOrUnknown(
              data['end_image_asset']!, _endImageAssetMeta));
    }
    if (data.containsKey('image_accessibility_desc')) {
      context.handle(
          _imageAccessibilityDescMeta,
          imageAccessibilityDesc.isAcceptableOrUnknown(
              data['image_accessibility_desc']!, _imageAccessibilityDescMeta));
    } else if (isInserting) {
      context.missing(_imageAccessibilityDescMeta);
    }
    if (data.containsKey('has_full_media')) {
      context.handle(
          _hasFullMediaMeta,
          hasFullMedia.isAcceptableOrUnknown(
              data['has_full_media']!, _hasFullMediaMeta));
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
          _isFavoriteMeta,
          isFavorite.isAcceptableOrUnknown(
              data['is_favorite']!, _isFavoriteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Exercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercise(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      muscleGroup: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}muscle_group'])!,
      secondaryMuscles: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}secondary_muscles'])!,
      mode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      equipment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}equipment'])!,
      level: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}level'])!,
      stepsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}steps_json'])!,
      commonMistakes: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}common_mistakes'])!,
      safetyWarning: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}safety_warning'])!,
      alternativesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}alternatives_json'])!,
      startImageAsset: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}start_image_asset']),
      endImageAsset: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}end_image_asset']),
      imageAccessibilityDesc: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}image_accessibility_desc'])!,
      hasFullMedia: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}has_full_media'])!,
      isFavorite: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_favorite'])!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class Exercise extends DataClass implements Insertable<Exercise> {
  final int id;
  final String slug;
  final String name;
  final String muscleGroup;
  final String secondaryMuscles;
  final String mode;
  final String equipment;
  final String level;
  final String stepsJson;
  final String commonMistakes;
  final String safetyWarning;
  final String alternativesJson;
  final String? startImageAsset;
  final String? endImageAsset;
  final String imageAccessibilityDesc;
  final bool hasFullMedia;
  final bool isFavorite;
  const Exercise(
      {required this.id,
      required this.slug,
      required this.name,
      required this.muscleGroup,
      required this.secondaryMuscles,
      required this.mode,
      required this.equipment,
      required this.level,
      required this.stepsJson,
      required this.commonMistakes,
      required this.safetyWarning,
      required this.alternativesJson,
      this.startImageAsset,
      this.endImageAsset,
      required this.imageAccessibilityDesc,
      required this.hasFullMedia,
      required this.isFavorite});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name'] = Variable<String>(name);
    map['muscle_group'] = Variable<String>(muscleGroup);
    map['secondary_muscles'] = Variable<String>(secondaryMuscles);
    map['mode'] = Variable<String>(mode);
    map['equipment'] = Variable<String>(equipment);
    map['level'] = Variable<String>(level);
    map['steps_json'] = Variable<String>(stepsJson);
    map['common_mistakes'] = Variable<String>(commonMistakes);
    map['safety_warning'] = Variable<String>(safetyWarning);
    map['alternatives_json'] = Variable<String>(alternativesJson);
    if (!nullToAbsent || startImageAsset != null) {
      map['start_image_asset'] = Variable<String>(startImageAsset);
    }
    if (!nullToAbsent || endImageAsset != null) {
      map['end_image_asset'] = Variable<String>(endImageAsset);
    }
    map['image_accessibility_desc'] = Variable<String>(imageAccessibilityDesc);
    map['has_full_media'] = Variable<bool>(hasFullMedia);
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      slug: Value(slug),
      name: Value(name),
      muscleGroup: Value(muscleGroup),
      secondaryMuscles: Value(secondaryMuscles),
      mode: Value(mode),
      equipment: Value(equipment),
      level: Value(level),
      stepsJson: Value(stepsJson),
      commonMistakes: Value(commonMistakes),
      safetyWarning: Value(safetyWarning),
      alternativesJson: Value(alternativesJson),
      startImageAsset: startImageAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(startImageAsset),
      endImageAsset: endImageAsset == null && nullToAbsent
          ? const Value.absent()
          : Value(endImageAsset),
      imageAccessibilityDesc: Value(imageAccessibilityDesc),
      hasFullMedia: Value(hasFullMedia),
      isFavorite: Value(isFavorite),
    );
  }

  factory Exercise.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercise(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      name: serializer.fromJson<String>(json['name']),
      muscleGroup: serializer.fromJson<String>(json['muscleGroup']),
      secondaryMuscles: serializer.fromJson<String>(json['secondaryMuscles']),
      mode: serializer.fromJson<String>(json['mode']),
      equipment: serializer.fromJson<String>(json['equipment']),
      level: serializer.fromJson<String>(json['level']),
      stepsJson: serializer.fromJson<String>(json['stepsJson']),
      commonMistakes: serializer.fromJson<String>(json['commonMistakes']),
      safetyWarning: serializer.fromJson<String>(json['safetyWarning']),
      alternativesJson: serializer.fromJson<String>(json['alternativesJson']),
      startImageAsset: serializer.fromJson<String?>(json['startImageAsset']),
      endImageAsset: serializer.fromJson<String?>(json['endImageAsset']),
      imageAccessibilityDesc:
          serializer.fromJson<String>(json['imageAccessibilityDesc']),
      hasFullMedia: serializer.fromJson<bool>(json['hasFullMedia']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'name': serializer.toJson<String>(name),
      'muscleGroup': serializer.toJson<String>(muscleGroup),
      'secondaryMuscles': serializer.toJson<String>(secondaryMuscles),
      'mode': serializer.toJson<String>(mode),
      'equipment': serializer.toJson<String>(equipment),
      'level': serializer.toJson<String>(level),
      'stepsJson': serializer.toJson<String>(stepsJson),
      'commonMistakes': serializer.toJson<String>(commonMistakes),
      'safetyWarning': serializer.toJson<String>(safetyWarning),
      'alternativesJson': serializer.toJson<String>(alternativesJson),
      'startImageAsset': serializer.toJson<String?>(startImageAsset),
      'endImageAsset': serializer.toJson<String?>(endImageAsset),
      'imageAccessibilityDesc':
          serializer.toJson<String>(imageAccessibilityDesc),
      'hasFullMedia': serializer.toJson<bool>(hasFullMedia),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  Exercise copyWith(
          {int? id,
          String? slug,
          String? name,
          String? muscleGroup,
          String? secondaryMuscles,
          String? mode,
          String? equipment,
          String? level,
          String? stepsJson,
          String? commonMistakes,
          String? safetyWarning,
          String? alternativesJson,
          Value<String?> startImageAsset = const Value.absent(),
          Value<String?> endImageAsset = const Value.absent(),
          String? imageAccessibilityDesc,
          bool? hasFullMedia,
          bool? isFavorite}) =>
      Exercise(
        id: id ?? this.id,
        slug: slug ?? this.slug,
        name: name ?? this.name,
        muscleGroup: muscleGroup ?? this.muscleGroup,
        secondaryMuscles: secondaryMuscles ?? this.secondaryMuscles,
        mode: mode ?? this.mode,
        equipment: equipment ?? this.equipment,
        level: level ?? this.level,
        stepsJson: stepsJson ?? this.stepsJson,
        commonMistakes: commonMistakes ?? this.commonMistakes,
        safetyWarning: safetyWarning ?? this.safetyWarning,
        alternativesJson: alternativesJson ?? this.alternativesJson,
        startImageAsset: startImageAsset.present
            ? startImageAsset.value
            : this.startImageAsset,
        endImageAsset:
            endImageAsset.present ? endImageAsset.value : this.endImageAsset,
        imageAccessibilityDesc:
            imageAccessibilityDesc ?? this.imageAccessibilityDesc,
        hasFullMedia: hasFullMedia ?? this.hasFullMedia,
        isFavorite: isFavorite ?? this.isFavorite,
      );
  Exercise copyWithCompanion(ExercisesCompanion data) {
    return Exercise(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      name: data.name.present ? data.name.value : this.name,
      muscleGroup:
          data.muscleGroup.present ? data.muscleGroup.value : this.muscleGroup,
      secondaryMuscles: data.secondaryMuscles.present
          ? data.secondaryMuscles.value
          : this.secondaryMuscles,
      mode: data.mode.present ? data.mode.value : this.mode,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      level: data.level.present ? data.level.value : this.level,
      stepsJson: data.stepsJson.present ? data.stepsJson.value : this.stepsJson,
      commonMistakes: data.commonMistakes.present
          ? data.commonMistakes.value
          : this.commonMistakes,
      safetyWarning: data.safetyWarning.present
          ? data.safetyWarning.value
          : this.safetyWarning,
      alternativesJson: data.alternativesJson.present
          ? data.alternativesJson.value
          : this.alternativesJson,
      startImageAsset: data.startImageAsset.present
          ? data.startImageAsset.value
          : this.startImageAsset,
      endImageAsset: data.endImageAsset.present
          ? data.endImageAsset.value
          : this.endImageAsset,
      imageAccessibilityDesc: data.imageAccessibilityDesc.present
          ? data.imageAccessibilityDesc.value
          : this.imageAccessibilityDesc,
      hasFullMedia: data.hasFullMedia.present
          ? data.hasFullMedia.value
          : this.hasFullMedia,
      isFavorite:
          data.isFavorite.present ? data.isFavorite.value : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercise(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('secondaryMuscles: $secondaryMuscles, ')
          ..write('mode: $mode, ')
          ..write('equipment: $equipment, ')
          ..write('level: $level, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('commonMistakes: $commonMistakes, ')
          ..write('safetyWarning: $safetyWarning, ')
          ..write('alternativesJson: $alternativesJson, ')
          ..write('startImageAsset: $startImageAsset, ')
          ..write('endImageAsset: $endImageAsset, ')
          ..write('imageAccessibilityDesc: $imageAccessibilityDesc, ')
          ..write('hasFullMedia: $hasFullMedia, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      slug,
      name,
      muscleGroup,
      secondaryMuscles,
      mode,
      equipment,
      level,
      stepsJson,
      commonMistakes,
      safetyWarning,
      alternativesJson,
      startImageAsset,
      endImageAsset,
      imageAccessibilityDesc,
      hasFullMedia,
      isFavorite);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercise &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.name == this.name &&
          other.muscleGroup == this.muscleGroup &&
          other.secondaryMuscles == this.secondaryMuscles &&
          other.mode == this.mode &&
          other.equipment == this.equipment &&
          other.level == this.level &&
          other.stepsJson == this.stepsJson &&
          other.commonMistakes == this.commonMistakes &&
          other.safetyWarning == this.safetyWarning &&
          other.alternativesJson == this.alternativesJson &&
          other.startImageAsset == this.startImageAsset &&
          other.endImageAsset == this.endImageAsset &&
          other.imageAccessibilityDesc == this.imageAccessibilityDesc &&
          other.hasFullMedia == this.hasFullMedia &&
          other.isFavorite == this.isFavorite);
}

class ExercisesCompanion extends UpdateCompanion<Exercise> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> name;
  final Value<String> muscleGroup;
  final Value<String> secondaryMuscles;
  final Value<String> mode;
  final Value<String> equipment;
  final Value<String> level;
  final Value<String> stepsJson;
  final Value<String> commonMistakes;
  final Value<String> safetyWarning;
  final Value<String> alternativesJson;
  final Value<String?> startImageAsset;
  final Value<String?> endImageAsset;
  final Value<String> imageAccessibilityDesc;
  final Value<bool> hasFullMedia;
  final Value<bool> isFavorite;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.name = const Value.absent(),
    this.muscleGroup = const Value.absent(),
    this.secondaryMuscles = const Value.absent(),
    this.mode = const Value.absent(),
    this.equipment = const Value.absent(),
    this.level = const Value.absent(),
    this.stepsJson = const Value.absent(),
    this.commonMistakes = const Value.absent(),
    this.safetyWarning = const Value.absent(),
    this.alternativesJson = const Value.absent(),
    this.startImageAsset = const Value.absent(),
    this.endImageAsset = const Value.absent(),
    this.imageAccessibilityDesc = const Value.absent(),
    this.hasFullMedia = const Value.absent(),
    this.isFavorite = const Value.absent(),
  });
  ExercisesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String name,
    required String muscleGroup,
    this.secondaryMuscles = const Value.absent(),
    required String mode,
    required String equipment,
    this.level = const Value.absent(),
    required String stepsJson,
    required String commonMistakes,
    required String safetyWarning,
    this.alternativesJson = const Value.absent(),
    this.startImageAsset = const Value.absent(),
    this.endImageAsset = const Value.absent(),
    required String imageAccessibilityDesc,
    this.hasFullMedia = const Value.absent(),
    this.isFavorite = const Value.absent(),
  })  : slug = Value(slug),
        name = Value(name),
        muscleGroup = Value(muscleGroup),
        mode = Value(mode),
        equipment = Value(equipment),
        stepsJson = Value(stepsJson),
        commonMistakes = Value(commonMistakes),
        safetyWarning = Value(safetyWarning),
        imageAccessibilityDesc = Value(imageAccessibilityDesc);
  static Insertable<Exercise> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? name,
    Expression<String>? muscleGroup,
    Expression<String>? secondaryMuscles,
    Expression<String>? mode,
    Expression<String>? equipment,
    Expression<String>? level,
    Expression<String>? stepsJson,
    Expression<String>? commonMistakes,
    Expression<String>? safetyWarning,
    Expression<String>? alternativesJson,
    Expression<String>? startImageAsset,
    Expression<String>? endImageAsset,
    Expression<String>? imageAccessibilityDesc,
    Expression<bool>? hasFullMedia,
    Expression<bool>? isFavorite,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (name != null) 'name': name,
      if (muscleGroup != null) 'muscle_group': muscleGroup,
      if (secondaryMuscles != null) 'secondary_muscles': secondaryMuscles,
      if (mode != null) 'mode': mode,
      if (equipment != null) 'equipment': equipment,
      if (level != null) 'level': level,
      if (stepsJson != null) 'steps_json': stepsJson,
      if (commonMistakes != null) 'common_mistakes': commonMistakes,
      if (safetyWarning != null) 'safety_warning': safetyWarning,
      if (alternativesJson != null) 'alternatives_json': alternativesJson,
      if (startImageAsset != null) 'start_image_asset': startImageAsset,
      if (endImageAsset != null) 'end_image_asset': endImageAsset,
      if (imageAccessibilityDesc != null)
        'image_accessibility_desc': imageAccessibilityDesc,
      if (hasFullMedia != null) 'has_full_media': hasFullMedia,
      if (isFavorite != null) 'is_favorite': isFavorite,
    });
  }

  ExercisesCompanion copyWith(
      {Value<int>? id,
      Value<String>? slug,
      Value<String>? name,
      Value<String>? muscleGroup,
      Value<String>? secondaryMuscles,
      Value<String>? mode,
      Value<String>? equipment,
      Value<String>? level,
      Value<String>? stepsJson,
      Value<String>? commonMistakes,
      Value<String>? safetyWarning,
      Value<String>? alternativesJson,
      Value<String?>? startImageAsset,
      Value<String?>? endImageAsset,
      Value<String>? imageAccessibilityDesc,
      Value<bool>? hasFullMedia,
      Value<bool>? isFavorite}) {
    return ExercisesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      secondaryMuscles: secondaryMuscles ?? this.secondaryMuscles,
      mode: mode ?? this.mode,
      equipment: equipment ?? this.equipment,
      level: level ?? this.level,
      stepsJson: stepsJson ?? this.stepsJson,
      commonMistakes: commonMistakes ?? this.commonMistakes,
      safetyWarning: safetyWarning ?? this.safetyWarning,
      alternativesJson: alternativesJson ?? this.alternativesJson,
      startImageAsset: startImageAsset ?? this.startImageAsset,
      endImageAsset: endImageAsset ?? this.endImageAsset,
      imageAccessibilityDesc:
          imageAccessibilityDesc ?? this.imageAccessibilityDesc,
      hasFullMedia: hasFullMedia ?? this.hasFullMedia,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (muscleGroup.present) {
      map['muscle_group'] = Variable<String>(muscleGroup.value);
    }
    if (secondaryMuscles.present) {
      map['secondary_muscles'] = Variable<String>(secondaryMuscles.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(equipment.value);
    }
    if (level.present) {
      map['level'] = Variable<String>(level.value);
    }
    if (stepsJson.present) {
      map['steps_json'] = Variable<String>(stepsJson.value);
    }
    if (commonMistakes.present) {
      map['common_mistakes'] = Variable<String>(commonMistakes.value);
    }
    if (safetyWarning.present) {
      map['safety_warning'] = Variable<String>(safetyWarning.value);
    }
    if (alternativesJson.present) {
      map['alternatives_json'] = Variable<String>(alternativesJson.value);
    }
    if (startImageAsset.present) {
      map['start_image_asset'] = Variable<String>(startImageAsset.value);
    }
    if (endImageAsset.present) {
      map['end_image_asset'] = Variable<String>(endImageAsset.value);
    }
    if (imageAccessibilityDesc.present) {
      map['image_accessibility_desc'] =
          Variable<String>(imageAccessibilityDesc.value);
    }
    if (hasFullMedia.present) {
      map['has_full_media'] = Variable<bool>(hasFullMedia.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('name: $name, ')
          ..write('muscleGroup: $muscleGroup, ')
          ..write('secondaryMuscles: $secondaryMuscles, ')
          ..write('mode: $mode, ')
          ..write('equipment: $equipment, ')
          ..write('level: $level, ')
          ..write('stepsJson: $stepsJson, ')
          ..write('commonMistakes: $commonMistakes, ')
          ..write('safetyWarning: $safetyWarning, ')
          ..write('alternativesJson: $alternativesJson, ')
          ..write('startImageAsset: $startImageAsset, ')
          ..write('endImageAsset: $endImageAsset, ')
          ..write('imageAccessibilityDesc: $imageAccessibilityDesc, ')
          ..write('hasFullMedia: $hasFullMedia, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _programTypeMeta =
      const VerificationMeta('programType');
  @override
  late final GeneratedColumn<String> programType = GeneratedColumn<String>(
      'program_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _activityCategoryMeta =
      const VerificationMeta('activityCategory');
  @override
  late final GeneratedColumn<String> activityCategory = GeneratedColumn<String>(
      'activity_category', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('strength'));
  static const VerificationMeta _sportSlugMeta =
      const VerificationMeta('sportSlug');
  @override
  late final GeneratedColumn<String> sportSlug = GeneratedColumn<String>(
      'sport_slug', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<int> rpe = GeneratedColumn<int>(
      'rpe', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationMinutesMeta =
      const VerificationMeta('durationMinutes');
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
      'duration_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _painReportedMeta =
      const VerificationMeta('painReported');
  @override
  late final GeneratedColumn<bool> painReported = GeneratedColumn<bool>(
      'pain_reported', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pain_reported" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _painAreaMeta =
      const VerificationMeta('painArea');
  @override
  late final GeneratedColumn<String> painArea = GeneratedColumn<String>(
      'pain_area', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
      'started_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  static const VerificationMeta _completedAtMeta =
      const VerificationMeta('completedAt');
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
      'completed_at', aliasedName, true,
      type: DriftSqlType.dateTime, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        programType,
        activityCategory,
        sportSlug,
        rpe,
        status,
        durationMinutes,
        painReported,
        painArea,
        notes,
        startedAt,
        completedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutSession> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('program_type')) {
      context.handle(
          _programTypeMeta,
          programType.isAcceptableOrUnknown(
              data['program_type']!, _programTypeMeta));
    } else if (isInserting) {
      context.missing(_programTypeMeta);
    }
    if (data.containsKey('activity_category')) {
      context.handle(
          _activityCategoryMeta,
          activityCategory.isAcceptableOrUnknown(
              data['activity_category']!, _activityCategoryMeta));
    }
    if (data.containsKey('sport_slug')) {
      context.handle(_sportSlugMeta,
          sportSlug.isAcceptableOrUnknown(data['sport_slug']!, _sportSlugMeta));
    }
    if (data.containsKey('rpe')) {
      context.handle(
          _rpeMeta, rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
          _durationMinutesMeta,
          durationMinutes.isAcceptableOrUnknown(
              data['duration_minutes']!, _durationMinutesMeta));
    }
    if (data.containsKey('pain_reported')) {
      context.handle(
          _painReportedMeta,
          painReported.isAcceptableOrUnknown(
              data['pain_reported']!, _painReportedMeta));
    }
    if (data.containsKey('pain_area')) {
      context.handle(_painAreaMeta,
          painArea.isAcceptableOrUnknown(data['pain_area']!, _painAreaMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    }
    if (data.containsKey('completed_at')) {
      context.handle(
          _completedAtMeta,
          completedAt.isAcceptableOrUnknown(
              data['completed_at']!, _completedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      programType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}program_type'])!,
      activityCategory: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}activity_category'])!,
      sportSlug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}sport_slug']),
      rpe: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rpe']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      durationMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_minutes'])!,
      painReported: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}pain_reported'])!,
      painArea: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pain_area']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}started_at'])!,
      completedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}completed_at']),
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final int id;
  final String dateKey;
  final String programType;
  final String activityCategory;
  final String? sportSlug;
  final int? rpe;
  final String status;
  final int durationMinutes;
  final bool painReported;
  final String? painArea;
  final String notes;
  final DateTime startedAt;
  final DateTime? completedAt;
  const WorkoutSession(
      {required this.id,
      required this.dateKey,
      required this.programType,
      required this.activityCategory,
      this.sportSlug,
      this.rpe,
      required this.status,
      required this.durationMinutes,
      required this.painReported,
      this.painArea,
      required this.notes,
      required this.startedAt,
      this.completedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['program_type'] = Variable<String>(programType);
    map['activity_category'] = Variable<String>(activityCategory);
    if (!nullToAbsent || sportSlug != null) {
      map['sport_slug'] = Variable<String>(sportSlug);
    }
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<int>(rpe);
    }
    map['status'] = Variable<String>(status);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['pain_reported'] = Variable<bool>(painReported);
    if (!nullToAbsent || painArea != null) {
      map['pain_area'] = Variable<String>(painArea);
    }
    map['notes'] = Variable<String>(notes);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      programType: Value(programType),
      activityCategory: Value(activityCategory),
      sportSlug: sportSlug == null && nullToAbsent
          ? const Value.absent()
          : Value(sportSlug),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      status: Value(status),
      durationMinutes: Value(durationMinutes),
      painReported: Value(painReported),
      painArea: painArea == null && nullToAbsent
          ? const Value.absent()
          : Value(painArea),
      notes: Value(notes),
      startedAt: Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory WorkoutSession.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      programType: serializer.fromJson<String>(json['programType']),
      activityCategory: serializer.fromJson<String>(json['activityCategory']),
      sportSlug: serializer.fromJson<String?>(json['sportSlug']),
      rpe: serializer.fromJson<int?>(json['rpe']),
      status: serializer.fromJson<String>(json['status']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      painReported: serializer.fromJson<bool>(json['painReported']),
      painArea: serializer.fromJson<String?>(json['painArea']),
      notes: serializer.fromJson<String>(json['notes']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'programType': serializer.toJson<String>(programType),
      'activityCategory': serializer.toJson<String>(activityCategory),
      'sportSlug': serializer.toJson<String?>(sportSlug),
      'rpe': serializer.toJson<int?>(rpe),
      'status': serializer.toJson<String>(status),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'painReported': serializer.toJson<bool>(painReported),
      'painArea': serializer.toJson<String?>(painArea),
      'notes': serializer.toJson<String>(notes),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  WorkoutSession copyWith(
          {int? id,
          String? dateKey,
          String? programType,
          String? activityCategory,
          Value<String?> sportSlug = const Value.absent(),
          Value<int?> rpe = const Value.absent(),
          String? status,
          int? durationMinutes,
          bool? painReported,
          Value<String?> painArea = const Value.absent(),
          String? notes,
          DateTime? startedAt,
          Value<DateTime?> completedAt = const Value.absent()}) =>
      WorkoutSession(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        programType: programType ?? this.programType,
        activityCategory: activityCategory ?? this.activityCategory,
        sportSlug: sportSlug.present ? sportSlug.value : this.sportSlug,
        rpe: rpe.present ? rpe.value : this.rpe,
        status: status ?? this.status,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        painReported: painReported ?? this.painReported,
        painArea: painArea.present ? painArea.value : this.painArea,
        notes: notes ?? this.notes,
        startedAt: startedAt ?? this.startedAt,
        completedAt: completedAt.present ? completedAt.value : this.completedAt,
      );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      programType:
          data.programType.present ? data.programType.value : this.programType,
      activityCategory: data.activityCategory.present
          ? data.activityCategory.value
          : this.activityCategory,
      sportSlug: data.sportSlug.present ? data.sportSlug.value : this.sportSlug,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      status: data.status.present ? data.status.value : this.status,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      painReported: data.painReported.present
          ? data.painReported.value
          : this.painReported,
      painArea: data.painArea.present ? data.painArea.value : this.painArea,
      notes: data.notes.present ? data.notes.value : this.notes,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt:
          data.completedAt.present ? data.completedAt.value : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('programType: $programType, ')
          ..write('activityCategory: $activityCategory, ')
          ..write('sportSlug: $sportSlug, ')
          ..write('rpe: $rpe, ')
          ..write('status: $status, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('painReported: $painReported, ')
          ..write('painArea: $painArea, ')
          ..write('notes: $notes, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      programType,
      activityCategory,
      sportSlug,
      rpe,
      status,
      durationMinutes,
      painReported,
      painArea,
      notes,
      startedAt,
      completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.programType == this.programType &&
          other.activityCategory == this.activityCategory &&
          other.sportSlug == this.sportSlug &&
          other.rpe == this.rpe &&
          other.status == this.status &&
          other.durationMinutes == this.durationMinutes &&
          other.painReported == this.painReported &&
          other.painArea == this.painArea &&
          other.notes == this.notes &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<String> programType;
  final Value<String> activityCategory;
  final Value<String?> sportSlug;
  final Value<int?> rpe;
  final Value<String> status;
  final Value<int> durationMinutes;
  final Value<bool> painReported;
  final Value<String?> painArea;
  final Value<String> notes;
  final Value<DateTime> startedAt;
  final Value<DateTime?> completedAt;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.programType = const Value.absent(),
    this.activityCategory = const Value.absent(),
    this.sportSlug = const Value.absent(),
    this.rpe = const Value.absent(),
    this.status = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.painReported = const Value.absent(),
    this.painArea = const Value.absent(),
    this.notes = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required String programType,
    this.activityCategory = const Value.absent(),
    this.sportSlug = const Value.absent(),
    this.rpe = const Value.absent(),
    required String status,
    this.durationMinutes = const Value.absent(),
    this.painReported = const Value.absent(),
    this.painArea = const Value.absent(),
    this.notes = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
  })  : dateKey = Value(dateKey),
        programType = Value(programType),
        status = Value(status);
  static Insertable<WorkoutSession> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<String>? programType,
    Expression<String>? activityCategory,
    Expression<String>? sportSlug,
    Expression<int>? rpe,
    Expression<String>? status,
    Expression<int>? durationMinutes,
    Expression<bool>? painReported,
    Expression<String>? painArea,
    Expression<String>? notes,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (programType != null) 'program_type': programType,
      if (activityCategory != null) 'activity_category': activityCategory,
      if (sportSlug != null) 'sport_slug': sportSlug,
      if (rpe != null) 'rpe': rpe,
      if (status != null) 'status': status,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (painReported != null) 'pain_reported': painReported,
      if (painArea != null) 'pain_area': painArea,
      if (notes != null) 'notes': notes,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
    });
  }

  WorkoutSessionsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<String>? programType,
      Value<String>? activityCategory,
      Value<String?>? sportSlug,
      Value<int?>? rpe,
      Value<String>? status,
      Value<int>? durationMinutes,
      Value<bool>? painReported,
      Value<String?>? painArea,
      Value<String>? notes,
      Value<DateTime>? startedAt,
      Value<DateTime?>? completedAt}) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      programType: programType ?? this.programType,
      activityCategory: activityCategory ?? this.activityCategory,
      sportSlug: sportSlug ?? this.sportSlug,
      rpe: rpe ?? this.rpe,
      status: status ?? this.status,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      painReported: painReported ?? this.painReported,
      painArea: painArea ?? this.painArea,
      notes: notes ?? this.notes,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (programType.present) {
      map['program_type'] = Variable<String>(programType.value);
    }
    if (activityCategory.present) {
      map['activity_category'] = Variable<String>(activityCategory.value);
    }
    if (sportSlug.present) {
      map['sport_slug'] = Variable<String>(sportSlug.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<int>(rpe.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (painReported.present) {
      map['pain_reported'] = Variable<bool>(painReported.value);
    }
    if (painArea.present) {
      map['pain_area'] = Variable<String>(painArea.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('programType: $programType, ')
          ..write('activityCategory: $activityCategory, ')
          ..write('sportSlug: $sportSlug, ')
          ..write('rpe: $rpe, ')
          ..write('status: $status, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('painReported: $painReported, ')
          ..write('painArea: $painArea, ')
          ..write('notes: $notes, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetsTable extends WorkoutSets
    with TableInfo<$WorkoutSetsTable, WorkoutSet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _sessionIdMeta =
      const VerificationMeta('sessionId');
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
      'session_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES workout_sessions (id) ON DELETE CASCADE'));
  static const VerificationMeta _exerciseIdMeta =
      const VerificationMeta('exerciseId');
  @override
  late final GeneratedColumn<int> exerciseId = GeneratedColumn<int>(
      'exercise_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES exercises (id) ON DELETE CASCADE'));
  static const VerificationMeta _setOrderMeta =
      const VerificationMeta('setOrder');
  @override
  late final GeneratedColumn<int> setOrder = GeneratedColumn<int>(
      'set_order', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _targetRepsMeta =
      const VerificationMeta('targetReps');
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
      'target_reps', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _actualRepsMeta =
      const VerificationMeta('actualReps');
  @override
  late final GeneratedColumn<int> actualReps = GeneratedColumn<int>(
      'actual_reps', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _weightKgX10Meta =
      const VerificationMeta('weightKgX10');
  @override
  late final GeneratedColumn<int> weightKgX10 = GeneratedColumn<int>(
      'weight_kg_x10', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _rpeMeta = const VerificationMeta('rpe');
  @override
  late final GeneratedColumn<int> rpe = GeneratedColumn<int>(
      'rpe', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _goodTechniqueMeta =
      const VerificationMeta('goodTechnique');
  @override
  late final GeneratedColumn<bool> goodTechnique = GeneratedColumn<bool>(
      'good_technique', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("good_technique" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _painFeltMeta =
      const VerificationMeta('painFelt');
  @override
  late final GeneratedColumn<bool> painFelt = GeneratedColumn<bool>(
      'pain_felt', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("pain_felt" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        sessionId,
        exerciseId,
        setOrder,
        targetReps,
        actualReps,
        weightKgX10,
        rpe,
        isCompleted,
        goodTechnique,
        painFelt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sets';
  @override
  VerificationContext validateIntegrity(Insertable<WorkoutSet> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(_sessionIdMeta,
          sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta));
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
          _exerciseIdMeta,
          exerciseId.isAcceptableOrUnknown(
              data['exercise_id']!, _exerciseIdMeta));
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('set_order')) {
      context.handle(_setOrderMeta,
          setOrder.isAcceptableOrUnknown(data['set_order']!, _setOrderMeta));
    } else if (isInserting) {
      context.missing(_setOrderMeta);
    }
    if (data.containsKey('target_reps')) {
      context.handle(
          _targetRepsMeta,
          targetReps.isAcceptableOrUnknown(
              data['target_reps']!, _targetRepsMeta));
    } else if (isInserting) {
      context.missing(_targetRepsMeta);
    }
    if (data.containsKey('actual_reps')) {
      context.handle(
          _actualRepsMeta,
          actualReps.isAcceptableOrUnknown(
              data['actual_reps']!, _actualRepsMeta));
    }
    if (data.containsKey('weight_kg_x10')) {
      context.handle(
          _weightKgX10Meta,
          weightKgX10.isAcceptableOrUnknown(
              data['weight_kg_x10']!, _weightKgX10Meta));
    }
    if (data.containsKey('rpe')) {
      context.handle(
          _rpeMeta, rpe.isAcceptableOrUnknown(data['rpe']!, _rpeMeta));
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('good_technique')) {
      context.handle(
          _goodTechniqueMeta,
          goodTechnique.isAcceptableOrUnknown(
              data['good_technique']!, _goodTechniqueMeta));
    }
    if (data.containsKey('pain_felt')) {
      context.handle(_painFeltMeta,
          painFelt.isAcceptableOrUnknown(data['pain_felt']!, _painFeltMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSet(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      sessionId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}session_id'])!,
      exerciseId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}exercise_id'])!,
      setOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}set_order'])!,
      targetReps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}target_reps'])!,
      actualReps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}actual_reps']),
      weightKgX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weight_kg_x10'])!,
      rpe: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rpe']),
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      goodTechnique: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}good_technique'])!,
      painFelt: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}pain_felt'])!,
    );
  }

  @override
  $WorkoutSetsTable createAlias(String alias) {
    return $WorkoutSetsTable(attachedDatabase, alias);
  }
}

class WorkoutSet extends DataClass implements Insertable<WorkoutSet> {
  final int id;
  final int sessionId;
  final int exerciseId;
  final int setOrder;
  final int targetReps;
  final int? actualReps;
  final int weightKgX10;
  final int? rpe;
  final bool isCompleted;
  final bool goodTechnique;
  final bool painFelt;
  const WorkoutSet(
      {required this.id,
      required this.sessionId,
      required this.exerciseId,
      required this.setOrder,
      required this.targetReps,
      this.actualReps,
      required this.weightKgX10,
      this.rpe,
      required this.isCompleted,
      required this.goodTechnique,
      required this.painFelt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['exercise_id'] = Variable<int>(exerciseId);
    map['set_order'] = Variable<int>(setOrder);
    map['target_reps'] = Variable<int>(targetReps);
    if (!nullToAbsent || actualReps != null) {
      map['actual_reps'] = Variable<int>(actualReps);
    }
    map['weight_kg_x10'] = Variable<int>(weightKgX10);
    if (!nullToAbsent || rpe != null) {
      map['rpe'] = Variable<int>(rpe);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    map['good_technique'] = Variable<bool>(goodTechnique);
    map['pain_felt'] = Variable<bool>(painFelt);
    return map;
  }

  WorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      exerciseId: Value(exerciseId),
      setOrder: Value(setOrder),
      targetReps: Value(targetReps),
      actualReps: actualReps == null && nullToAbsent
          ? const Value.absent()
          : Value(actualReps),
      weightKgX10: Value(weightKgX10),
      rpe: rpe == null && nullToAbsent ? const Value.absent() : Value(rpe),
      isCompleted: Value(isCompleted),
      goodTechnique: Value(goodTechnique),
      painFelt: Value(painFelt),
    );
  }

  factory WorkoutSet.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSet(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      exerciseId: serializer.fromJson<int>(json['exerciseId']),
      setOrder: serializer.fromJson<int>(json['setOrder']),
      targetReps: serializer.fromJson<int>(json['targetReps']),
      actualReps: serializer.fromJson<int?>(json['actualReps']),
      weightKgX10: serializer.fromJson<int>(json['weightKgX10']),
      rpe: serializer.fromJson<int?>(json['rpe']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      goodTechnique: serializer.fromJson<bool>(json['goodTechnique']),
      painFelt: serializer.fromJson<bool>(json['painFelt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'exerciseId': serializer.toJson<int>(exerciseId),
      'setOrder': serializer.toJson<int>(setOrder),
      'targetReps': serializer.toJson<int>(targetReps),
      'actualReps': serializer.toJson<int?>(actualReps),
      'weightKgX10': serializer.toJson<int>(weightKgX10),
      'rpe': serializer.toJson<int?>(rpe),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'goodTechnique': serializer.toJson<bool>(goodTechnique),
      'painFelt': serializer.toJson<bool>(painFelt),
    };
  }

  WorkoutSet copyWith(
          {int? id,
          int? sessionId,
          int? exerciseId,
          int? setOrder,
          int? targetReps,
          Value<int?> actualReps = const Value.absent(),
          int? weightKgX10,
          Value<int?> rpe = const Value.absent(),
          bool? isCompleted,
          bool? goodTechnique,
          bool? painFelt}) =>
      WorkoutSet(
        id: id ?? this.id,
        sessionId: sessionId ?? this.sessionId,
        exerciseId: exerciseId ?? this.exerciseId,
        setOrder: setOrder ?? this.setOrder,
        targetReps: targetReps ?? this.targetReps,
        actualReps: actualReps.present ? actualReps.value : this.actualReps,
        weightKgX10: weightKgX10 ?? this.weightKgX10,
        rpe: rpe.present ? rpe.value : this.rpe,
        isCompleted: isCompleted ?? this.isCompleted,
        goodTechnique: goodTechnique ?? this.goodTechnique,
        painFelt: painFelt ?? this.painFelt,
      );
  WorkoutSet copyWithCompanion(WorkoutSetsCompanion data) {
    return WorkoutSet(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      exerciseId:
          data.exerciseId.present ? data.exerciseId.value : this.exerciseId,
      setOrder: data.setOrder.present ? data.setOrder.value : this.setOrder,
      targetReps:
          data.targetReps.present ? data.targetReps.value : this.targetReps,
      actualReps:
          data.actualReps.present ? data.actualReps.value : this.actualReps,
      weightKgX10:
          data.weightKgX10.present ? data.weightKgX10.value : this.weightKgX10,
      rpe: data.rpe.present ? data.rpe.value : this.rpe,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      goodTechnique: data.goodTechnique.present
          ? data.goodTechnique.value
          : this.goodTechnique,
      painFelt: data.painFelt.present ? data.painFelt.value : this.painFelt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSet(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setOrder: $setOrder, ')
          ..write('targetReps: $targetReps, ')
          ..write('actualReps: $actualReps, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('rpe: $rpe, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('goodTechnique: $goodTechnique, ')
          ..write('painFelt: $painFelt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      sessionId,
      exerciseId,
      setOrder,
      targetReps,
      actualReps,
      weightKgX10,
      rpe,
      isCompleted,
      goodTechnique,
      painFelt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSet &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.exerciseId == this.exerciseId &&
          other.setOrder == this.setOrder &&
          other.targetReps == this.targetReps &&
          other.actualReps == this.actualReps &&
          other.weightKgX10 == this.weightKgX10 &&
          other.rpe == this.rpe &&
          other.isCompleted == this.isCompleted &&
          other.goodTechnique == this.goodTechnique &&
          other.painFelt == this.painFelt);
}

class WorkoutSetsCompanion extends UpdateCompanion<WorkoutSet> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int> exerciseId;
  final Value<int> setOrder;
  final Value<int> targetReps;
  final Value<int?> actualReps;
  final Value<int> weightKgX10;
  final Value<int?> rpe;
  final Value<bool> isCompleted;
  final Value<bool> goodTechnique;
  final Value<bool> painFelt;
  const WorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.setOrder = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.actualReps = const Value.absent(),
    this.weightKgX10 = const Value.absent(),
    this.rpe = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.goodTechnique = const Value.absent(),
    this.painFelt = const Value.absent(),
  });
  WorkoutSetsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required int exerciseId,
    required int setOrder,
    required int targetReps,
    this.actualReps = const Value.absent(),
    this.weightKgX10 = const Value.absent(),
    this.rpe = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.goodTechnique = const Value.absent(),
    this.painFelt = const Value.absent(),
  })  : sessionId = Value(sessionId),
        exerciseId = Value(exerciseId),
        setOrder = Value(setOrder),
        targetReps = Value(targetReps);
  static Insertable<WorkoutSet> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? exerciseId,
    Expression<int>? setOrder,
    Expression<int>? targetReps,
    Expression<int>? actualReps,
    Expression<int>? weightKgX10,
    Expression<int>? rpe,
    Expression<bool>? isCompleted,
    Expression<bool>? goodTechnique,
    Expression<bool>? painFelt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (setOrder != null) 'set_order': setOrder,
      if (targetReps != null) 'target_reps': targetReps,
      if (actualReps != null) 'actual_reps': actualReps,
      if (weightKgX10 != null) 'weight_kg_x10': weightKgX10,
      if (rpe != null) 'rpe': rpe,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (goodTechnique != null) 'good_technique': goodTechnique,
      if (painFelt != null) 'pain_felt': painFelt,
    });
  }

  WorkoutSetsCompanion copyWith(
      {Value<int>? id,
      Value<int>? sessionId,
      Value<int>? exerciseId,
      Value<int>? setOrder,
      Value<int>? targetReps,
      Value<int?>? actualReps,
      Value<int>? weightKgX10,
      Value<int?>? rpe,
      Value<bool>? isCompleted,
      Value<bool>? goodTechnique,
      Value<bool>? painFelt}) {
    return WorkoutSetsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      exerciseId: exerciseId ?? this.exerciseId,
      setOrder: setOrder ?? this.setOrder,
      targetReps: targetReps ?? this.targetReps,
      actualReps: actualReps ?? this.actualReps,
      weightKgX10: weightKgX10 ?? this.weightKgX10,
      rpe: rpe ?? this.rpe,
      isCompleted: isCompleted ?? this.isCompleted,
      goodTechnique: goodTechnique ?? this.goodTechnique,
      painFelt: painFelt ?? this.painFelt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<int>(exerciseId.value);
    }
    if (setOrder.present) {
      map['set_order'] = Variable<int>(setOrder.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (actualReps.present) {
      map['actual_reps'] = Variable<int>(actualReps.value);
    }
    if (weightKgX10.present) {
      map['weight_kg_x10'] = Variable<int>(weightKgX10.value);
    }
    if (rpe.present) {
      map['rpe'] = Variable<int>(rpe.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (goodTechnique.present) {
      map['good_technique'] = Variable<bool>(goodTechnique.value);
    }
    if (painFelt.present) {
      map['pain_felt'] = Variable<bool>(painFelt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('setOrder: $setOrder, ')
          ..write('targetReps: $targetReps, ')
          ..write('actualReps: $actualReps, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('rpe: $rpe, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('goodTechnique: $goodTechnique, ')
          ..write('painFelt: $painFelt')
          ..write(')'))
        .toString();
  }
}

class $DailyRoutinesTable extends DailyRoutines
    with TableInfo<$DailyRoutinesTable, DailyRoutine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyRoutinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledTimeMeta =
      const VerificationMeta('scheduledTime');
  @override
  late final GeneratedColumn<String> scheduledTime = GeneratedColumn<String>(
      'scheduled_time', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _durationMinutesMeta =
      const VerificationMeta('durationMinutes');
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
      'duration_minutes', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('planned'));
  static const VerificationMeta _workdayModeMeta =
      const VerificationMeta('workdayMode');
  @override
  late final GeneratedColumn<String> workdayMode = GeneratedColumn<String>(
      'workday_mode', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('normal'));
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _purposeMeta =
      const VerificationMeta('purpose');
  @override
  late final GeneratedColumn<String> purpose = GeneratedColumn<String>(
      'purpose', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _recordedOutcomeMeta =
      const VerificationMeta('recordedOutcome');
  @override
  late final GeneratedColumn<String> recordedOutcome = GeneratedColumn<String>(
      'recorded_outcome', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _swappedFromTitleMeta =
      const VerificationMeta('swappedFromTitle');
  @override
  late final GeneratedColumn<String> swappedFromTitle = GeneratedColumn<String>(
      'swapped_from_title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _swapReasonMeta =
      const VerificationMeta('swapReason');
  @override
  late final GeneratedColumn<String> swapReason = GeneratedColumn<String>(
      'swap_reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _skipReasonMeta =
      const VerificationMeta('skipReason');
  @override
  late final GeneratedColumn<String> skipReason = GeneratedColumn<String>(
      'skip_reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _skipNotesMeta =
      const VerificationMeta('skipNotes');
  @override
  late final GeneratedColumn<String> skipNotes = GeneratedColumn<String>(
      'skip_notes', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _isCustomMeta =
      const VerificationMeta('isCustom');
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
      'is_custom', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_custom" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        title,
        category,
        scheduledTime,
        durationMinutes,
        status,
        workdayMode,
        description,
        purpose,
        recordedOutcome,
        swappedFromTitle,
        swapReason,
        skipReason,
        skipNotes,
        isCustom,
        notes
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_routines';
  @override
  VerificationContext validateIntegrity(Insertable<DailyRoutine> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('scheduled_time')) {
      context.handle(
          _scheduledTimeMeta,
          scheduledTime.isAcceptableOrUnknown(
              data['scheduled_time']!, _scheduledTimeMeta));
    } else if (isInserting) {
      context.missing(_scheduledTimeMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
          _durationMinutesMeta,
          durationMinutes.isAcceptableOrUnknown(
              data['duration_minutes']!, _durationMinutesMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('workday_mode')) {
      context.handle(
          _workdayModeMeta,
          workdayMode.isAcceptableOrUnknown(
              data['workday_mode']!, _workdayModeMeta));
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    }
    if (data.containsKey('purpose')) {
      context.handle(_purposeMeta,
          purpose.isAcceptableOrUnknown(data['purpose']!, _purposeMeta));
    }
    if (data.containsKey('recorded_outcome')) {
      context.handle(
          _recordedOutcomeMeta,
          recordedOutcome.isAcceptableOrUnknown(
              data['recorded_outcome']!, _recordedOutcomeMeta));
    }
    if (data.containsKey('swapped_from_title')) {
      context.handle(
          _swappedFromTitleMeta,
          swappedFromTitle.isAcceptableOrUnknown(
              data['swapped_from_title']!, _swappedFromTitleMeta));
    }
    if (data.containsKey('swap_reason')) {
      context.handle(
          _swapReasonMeta,
          swapReason.isAcceptableOrUnknown(
              data['swap_reason']!, _swapReasonMeta));
    }
    if (data.containsKey('skip_reason')) {
      context.handle(
          _skipReasonMeta,
          skipReason.isAcceptableOrUnknown(
              data['skip_reason']!, _skipReasonMeta));
    }
    if (data.containsKey('skip_notes')) {
      context.handle(_skipNotesMeta,
          skipNotes.isAcceptableOrUnknown(data['skip_notes']!, _skipNotesMeta));
    }
    if (data.containsKey('is_custom')) {
      context.handle(_isCustomMeta,
          isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DailyRoutine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyRoutine(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      scheduledTime: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}scheduled_time'])!,
      durationMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_minutes'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      workdayMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workday_mode'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      purpose: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}purpose'])!,
      recordedOutcome: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}recorded_outcome'])!,
      swappedFromTitle: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}swapped_from_title']),
      swapReason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}swap_reason']),
      skipReason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}skip_reason']),
      skipNotes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}skip_notes']),
      isCustom: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_custom'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
    );
  }

  @override
  $DailyRoutinesTable createAlias(String alias) {
    return $DailyRoutinesTable(attachedDatabase, alias);
  }
}

class DailyRoutine extends DataClass implements Insertable<DailyRoutine> {
  final int id;
  final String dateKey;
  final String title;
  final String category;
  final String scheduledTime;
  final int durationMinutes;
  final String status;
  final String workdayMode;
  final String description;
  final String purpose;
  final String recordedOutcome;
  final String? swappedFromTitle;
  final String? swapReason;
  final String? skipReason;
  final String? skipNotes;
  final bool isCustom;
  final String notes;
  const DailyRoutine(
      {required this.id,
      required this.dateKey,
      required this.title,
      required this.category,
      required this.scheduledTime,
      required this.durationMinutes,
      required this.status,
      required this.workdayMode,
      required this.description,
      required this.purpose,
      required this.recordedOutcome,
      this.swappedFromTitle,
      this.swapReason,
      this.skipReason,
      this.skipNotes,
      required this.isCustom,
      required this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['scheduled_time'] = Variable<String>(scheduledTime);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['status'] = Variable<String>(status);
    map['workday_mode'] = Variable<String>(workdayMode);
    map['description'] = Variable<String>(description);
    map['purpose'] = Variable<String>(purpose);
    map['recorded_outcome'] = Variable<String>(recordedOutcome);
    if (!nullToAbsent || swappedFromTitle != null) {
      map['swapped_from_title'] = Variable<String>(swappedFromTitle);
    }
    if (!nullToAbsent || swapReason != null) {
      map['swap_reason'] = Variable<String>(swapReason);
    }
    if (!nullToAbsent || skipReason != null) {
      map['skip_reason'] = Variable<String>(skipReason);
    }
    if (!nullToAbsent || skipNotes != null) {
      map['skip_notes'] = Variable<String>(skipNotes);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  DailyRoutinesCompanion toCompanion(bool nullToAbsent) {
    return DailyRoutinesCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      title: Value(title),
      category: Value(category),
      scheduledTime: Value(scheduledTime),
      durationMinutes: Value(durationMinutes),
      status: Value(status),
      workdayMode: Value(workdayMode),
      description: Value(description),
      purpose: Value(purpose),
      recordedOutcome: Value(recordedOutcome),
      swappedFromTitle: swappedFromTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(swappedFromTitle),
      swapReason: swapReason == null && nullToAbsent
          ? const Value.absent()
          : Value(swapReason),
      skipReason: skipReason == null && nullToAbsent
          ? const Value.absent()
          : Value(skipReason),
      skipNotes: skipNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(skipNotes),
      isCustom: Value(isCustom),
      notes: Value(notes),
    );
  }

  factory DailyRoutine.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyRoutine(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      scheduledTime: serializer.fromJson<String>(json['scheduledTime']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      status: serializer.fromJson<String>(json['status']),
      workdayMode: serializer.fromJson<String>(json['workdayMode']),
      description: serializer.fromJson<String>(json['description']),
      purpose: serializer.fromJson<String>(json['purpose']),
      recordedOutcome: serializer.fromJson<String>(json['recordedOutcome']),
      swappedFromTitle: serializer.fromJson<String?>(json['swappedFromTitle']),
      swapReason: serializer.fromJson<String?>(json['swapReason']),
      skipReason: serializer.fromJson<String?>(json['skipReason']),
      skipNotes: serializer.fromJson<String?>(json['skipNotes']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'scheduledTime': serializer.toJson<String>(scheduledTime),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'status': serializer.toJson<String>(status),
      'workdayMode': serializer.toJson<String>(workdayMode),
      'description': serializer.toJson<String>(description),
      'purpose': serializer.toJson<String>(purpose),
      'recordedOutcome': serializer.toJson<String>(recordedOutcome),
      'swappedFromTitle': serializer.toJson<String?>(swappedFromTitle),
      'swapReason': serializer.toJson<String?>(swapReason),
      'skipReason': serializer.toJson<String?>(skipReason),
      'skipNotes': serializer.toJson<String?>(skipNotes),
      'isCustom': serializer.toJson<bool>(isCustom),
      'notes': serializer.toJson<String>(notes),
    };
  }

  DailyRoutine copyWith(
          {int? id,
          String? dateKey,
          String? title,
          String? category,
          String? scheduledTime,
          int? durationMinutes,
          String? status,
          String? workdayMode,
          String? description,
          String? purpose,
          String? recordedOutcome,
          Value<String?> swappedFromTitle = const Value.absent(),
          Value<String?> swapReason = const Value.absent(),
          Value<String?> skipReason = const Value.absent(),
          Value<String?> skipNotes = const Value.absent(),
          bool? isCustom,
          String? notes}) =>
      DailyRoutine(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        title: title ?? this.title,
        category: category ?? this.category,
        scheduledTime: scheduledTime ?? this.scheduledTime,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        status: status ?? this.status,
        workdayMode: workdayMode ?? this.workdayMode,
        description: description ?? this.description,
        purpose: purpose ?? this.purpose,
        recordedOutcome: recordedOutcome ?? this.recordedOutcome,
        swappedFromTitle: swappedFromTitle.present
            ? swappedFromTitle.value
            : this.swappedFromTitle,
        swapReason: swapReason.present ? swapReason.value : this.swapReason,
        skipReason: skipReason.present ? skipReason.value : this.skipReason,
        skipNotes: skipNotes.present ? skipNotes.value : this.skipNotes,
        isCustom: isCustom ?? this.isCustom,
        notes: notes ?? this.notes,
      );
  DailyRoutine copyWithCompanion(DailyRoutinesCompanion data) {
    return DailyRoutine(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      scheduledTime: data.scheduledTime.present
          ? data.scheduledTime.value
          : this.scheduledTime,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      status: data.status.present ? data.status.value : this.status,
      workdayMode:
          data.workdayMode.present ? data.workdayMode.value : this.workdayMode,
      description:
          data.description.present ? data.description.value : this.description,
      purpose: data.purpose.present ? data.purpose.value : this.purpose,
      recordedOutcome: data.recordedOutcome.present
          ? data.recordedOutcome.value
          : this.recordedOutcome,
      swappedFromTitle: data.swappedFromTitle.present
          ? data.swappedFromTitle.value
          : this.swappedFromTitle,
      swapReason:
          data.swapReason.present ? data.swapReason.value : this.swapReason,
      skipReason:
          data.skipReason.present ? data.skipReason.value : this.skipReason,
      skipNotes: data.skipNotes.present ? data.skipNotes.value : this.skipNotes,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyRoutine(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('status: $status, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('description: $description, ')
          ..write('purpose: $purpose, ')
          ..write('recordedOutcome: $recordedOutcome, ')
          ..write('swappedFromTitle: $swappedFromTitle, ')
          ..write('swapReason: $swapReason, ')
          ..write('skipReason: $skipReason, ')
          ..write('skipNotes: $skipNotes, ')
          ..write('isCustom: $isCustom, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      title,
      category,
      scheduledTime,
      durationMinutes,
      status,
      workdayMode,
      description,
      purpose,
      recordedOutcome,
      swappedFromTitle,
      swapReason,
      skipReason,
      skipNotes,
      isCustom,
      notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyRoutine &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.title == this.title &&
          other.category == this.category &&
          other.scheduledTime == this.scheduledTime &&
          other.durationMinutes == this.durationMinutes &&
          other.status == this.status &&
          other.workdayMode == this.workdayMode &&
          other.description == this.description &&
          other.purpose == this.purpose &&
          other.recordedOutcome == this.recordedOutcome &&
          other.swappedFromTitle == this.swappedFromTitle &&
          other.swapReason == this.swapReason &&
          other.skipReason == this.skipReason &&
          other.skipNotes == this.skipNotes &&
          other.isCustom == this.isCustom &&
          other.notes == this.notes);
}

class DailyRoutinesCompanion extends UpdateCompanion<DailyRoutine> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<String> title;
  final Value<String> category;
  final Value<String> scheduledTime;
  final Value<int> durationMinutes;
  final Value<String> status;
  final Value<String> workdayMode;
  final Value<String> description;
  final Value<String> purpose;
  final Value<String> recordedOutcome;
  final Value<String?> swappedFromTitle;
  final Value<String?> swapReason;
  final Value<String?> skipReason;
  final Value<String?> skipNotes;
  final Value<bool> isCustom;
  final Value<String> notes;
  const DailyRoutinesCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.scheduledTime = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.status = const Value.absent(),
    this.workdayMode = const Value.absent(),
    this.description = const Value.absent(),
    this.purpose = const Value.absent(),
    this.recordedOutcome = const Value.absent(),
    this.swappedFromTitle = const Value.absent(),
    this.swapReason = const Value.absent(),
    this.skipReason = const Value.absent(),
    this.skipNotes = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.notes = const Value.absent(),
  });
  DailyRoutinesCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required String title,
    required String category,
    required String scheduledTime,
    this.durationMinutes = const Value.absent(),
    this.status = const Value.absent(),
    this.workdayMode = const Value.absent(),
    this.description = const Value.absent(),
    this.purpose = const Value.absent(),
    this.recordedOutcome = const Value.absent(),
    this.swappedFromTitle = const Value.absent(),
    this.swapReason = const Value.absent(),
    this.skipReason = const Value.absent(),
    this.skipNotes = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.notes = const Value.absent(),
  })  : dateKey = Value(dateKey),
        title = Value(title),
        category = Value(category),
        scheduledTime = Value(scheduledTime);
  static Insertable<DailyRoutine> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? scheduledTime,
    Expression<int>? durationMinutes,
    Expression<String>? status,
    Expression<String>? workdayMode,
    Expression<String>? description,
    Expression<String>? purpose,
    Expression<String>? recordedOutcome,
    Expression<String>? swappedFromTitle,
    Expression<String>? swapReason,
    Expression<String>? skipReason,
    Expression<String>? skipNotes,
    Expression<bool>? isCustom,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (scheduledTime != null) 'scheduled_time': scheduledTime,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (status != null) 'status': status,
      if (workdayMode != null) 'workday_mode': workdayMode,
      if (description != null) 'description': description,
      if (purpose != null) 'purpose': purpose,
      if (recordedOutcome != null) 'recorded_outcome': recordedOutcome,
      if (swappedFromTitle != null) 'swapped_from_title': swappedFromTitle,
      if (swapReason != null) 'swap_reason': swapReason,
      if (skipReason != null) 'skip_reason': skipReason,
      if (skipNotes != null) 'skip_notes': skipNotes,
      if (isCustom != null) 'is_custom': isCustom,
      if (notes != null) 'notes': notes,
    });
  }

  DailyRoutinesCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<String>? title,
      Value<String>? category,
      Value<String>? scheduledTime,
      Value<int>? durationMinutes,
      Value<String>? status,
      Value<String>? workdayMode,
      Value<String>? description,
      Value<String>? purpose,
      Value<String>? recordedOutcome,
      Value<String?>? swappedFromTitle,
      Value<String?>? swapReason,
      Value<String?>? skipReason,
      Value<String?>? skipNotes,
      Value<bool>? isCustom,
      Value<String>? notes}) {
    return DailyRoutinesCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      title: title ?? this.title,
      category: category ?? this.category,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      status: status ?? this.status,
      workdayMode: workdayMode ?? this.workdayMode,
      description: description ?? this.description,
      purpose: purpose ?? this.purpose,
      recordedOutcome: recordedOutcome ?? this.recordedOutcome,
      swappedFromTitle: swappedFromTitle ?? this.swappedFromTitle,
      swapReason: swapReason ?? this.swapReason,
      skipReason: skipReason ?? this.skipReason,
      skipNotes: skipNotes ?? this.skipNotes,
      isCustom: isCustom ?? this.isCustom,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (scheduledTime.present) {
      map['scheduled_time'] = Variable<String>(scheduledTime.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (workdayMode.present) {
      map['workday_mode'] = Variable<String>(workdayMode.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (purpose.present) {
      map['purpose'] = Variable<String>(purpose.value);
    }
    if (recordedOutcome.present) {
      map['recorded_outcome'] = Variable<String>(recordedOutcome.value);
    }
    if (swappedFromTitle.present) {
      map['swapped_from_title'] = Variable<String>(swappedFromTitle.value);
    }
    if (swapReason.present) {
      map['swap_reason'] = Variable<String>(swapReason.value);
    }
    if (skipReason.present) {
      map['skip_reason'] = Variable<String>(skipReason.value);
    }
    if (skipNotes.present) {
      map['skip_notes'] = Variable<String>(skipNotes.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyRoutinesCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('scheduledTime: $scheduledTime, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('status: $status, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('description: $description, ')
          ..write('purpose: $purpose, ')
          ..write('recordedOutcome: $recordedOutcome, ')
          ..write('swappedFromTitle: $swappedFromTitle, ')
          ..write('swapReason: $swapReason, ')
          ..write('skipReason: $skipReason, ')
          ..write('skipNotes: $skipNotes, ')
          ..write('isCustom: $isCustom, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $RoutineActionLogsTable extends RoutineActionLogs
    with TableInfo<$RoutineActionLogsTable, RoutineActionLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineActionLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _routineIdMeta =
      const VerificationMeta('routineId');
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
      'routine_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _targetKindMeta =
      const VerificationMeta('targetKind');
  @override
  late final GeneratedColumn<String> targetKind = GeneratedColumn<String>(
      'target_kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actionTypeMeta =
      const VerificationMeta('actionType');
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
      'action_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fromTitleMeta =
      const VerificationMeta('fromTitle');
  @override
  late final GeneratedColumn<String> fromTitle = GeneratedColumn<String>(
      'from_title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _toTitleMeta =
      const VerificationMeta('toTitle');
  @override
  late final GeneratedColumn<String> toTitle = GeneratedColumn<String>(
      'to_title', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _painAreaMeta =
      const VerificationMeta('painArea');
  @override
  late final GeneratedColumn<String> painArea = GeneratedColumn<String>(
      'pain_area', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _followUpMeta =
      const VerificationMeta('followUp');
  @override
  late final GeneratedColumn<String> followUp = GeneratedColumn<String>(
      'follow_up', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        routineId,
        targetKind,
        actionType,
        fromTitle,
        toTitle,
        reason,
        painArea,
        followUp,
        notes,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_action_logs';
  @override
  VerificationContext validateIntegrity(Insertable<RoutineActionLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(_routineIdMeta,
          routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta));
    }
    if (data.containsKey('target_kind')) {
      context.handle(
          _targetKindMeta,
          targetKind.isAcceptableOrUnknown(
              data['target_kind']!, _targetKindMeta));
    } else if (isInserting) {
      context.missing(_targetKindMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
          _actionTypeMeta,
          actionType.isAcceptableOrUnknown(
              data['action_type']!, _actionTypeMeta));
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('from_title')) {
      context.handle(_fromTitleMeta,
          fromTitle.isAcceptableOrUnknown(data['from_title']!, _fromTitleMeta));
    } else if (isInserting) {
      context.missing(_fromTitleMeta);
    }
    if (data.containsKey('to_title')) {
      context.handle(_toTitleMeta,
          toTitle.isAcceptableOrUnknown(data['to_title']!, _toTitleMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('pain_area')) {
      context.handle(_painAreaMeta,
          painArea.isAcceptableOrUnknown(data['pain_area']!, _painAreaMeta));
    }
    if (data.containsKey('follow_up')) {
      context.handle(_followUpMeta,
          followUp.isAcceptableOrUnknown(data['follow_up']!, _followUpMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineActionLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineActionLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      routineId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}routine_id']),
      targetKind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_kind'])!,
      actionType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}action_type'])!,
      fromTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_title'])!,
      toTitle: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_title']),
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason']),
      painArea: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pain_area']),
      followUp: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}follow_up']),
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RoutineActionLogsTable createAlias(String alias) {
    return $RoutineActionLogsTable(attachedDatabase, alias);
  }
}

class RoutineActionLog extends DataClass
    implements Insertable<RoutineActionLog> {
  final int id;
  final String dateKey;
  final int? routineId;
  final String targetKind;
  final String actionType;
  final String fromTitle;
  final String? toTitle;
  final String? reason;
  final String? painArea;
  final String? followUp;
  final String notes;
  final DateTime createdAt;
  const RoutineActionLog(
      {required this.id,
      required this.dateKey,
      this.routineId,
      required this.targetKind,
      required this.actionType,
      required this.fromTitle,
      this.toTitle,
      this.reason,
      this.painArea,
      this.followUp,
      required this.notes,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    map['target_kind'] = Variable<String>(targetKind);
    map['action_type'] = Variable<String>(actionType);
    map['from_title'] = Variable<String>(fromTitle);
    if (!nullToAbsent || toTitle != null) {
      map['to_title'] = Variable<String>(toTitle);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || painArea != null) {
      map['pain_area'] = Variable<String>(painArea);
    }
    if (!nullToAbsent || followUp != null) {
      map['follow_up'] = Variable<String>(followUp);
    }
    map['notes'] = Variable<String>(notes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RoutineActionLogsCompanion toCompanion(bool nullToAbsent) {
    return RoutineActionLogsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      targetKind: Value(targetKind),
      actionType: Value(actionType),
      fromTitle: Value(fromTitle),
      toTitle: toTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(toTitle),
      reason:
          reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      painArea: painArea == null && nullToAbsent
          ? const Value.absent()
          : Value(painArea),
      followUp: followUp == null && nullToAbsent
          ? const Value.absent()
          : Value(followUp),
      notes: Value(notes),
      createdAt: Value(createdAt),
    );
  }

  factory RoutineActionLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineActionLog(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      routineId: serializer.fromJson<int?>(json['routineId']),
      targetKind: serializer.fromJson<String>(json['targetKind']),
      actionType: serializer.fromJson<String>(json['actionType']),
      fromTitle: serializer.fromJson<String>(json['fromTitle']),
      toTitle: serializer.fromJson<String?>(json['toTitle']),
      reason: serializer.fromJson<String?>(json['reason']),
      painArea: serializer.fromJson<String?>(json['painArea']),
      followUp: serializer.fromJson<String?>(json['followUp']),
      notes: serializer.fromJson<String>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'routineId': serializer.toJson<int?>(routineId),
      'targetKind': serializer.toJson<String>(targetKind),
      'actionType': serializer.toJson<String>(actionType),
      'fromTitle': serializer.toJson<String>(fromTitle),
      'toTitle': serializer.toJson<String?>(toTitle),
      'reason': serializer.toJson<String?>(reason),
      'painArea': serializer.toJson<String?>(painArea),
      'followUp': serializer.toJson<String?>(followUp),
      'notes': serializer.toJson<String>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RoutineActionLog copyWith(
          {int? id,
          String? dateKey,
          Value<int?> routineId = const Value.absent(),
          String? targetKind,
          String? actionType,
          String? fromTitle,
          Value<String?> toTitle = const Value.absent(),
          Value<String?> reason = const Value.absent(),
          Value<String?> painArea = const Value.absent(),
          Value<String?> followUp = const Value.absent(),
          String? notes,
          DateTime? createdAt}) =>
      RoutineActionLog(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        routineId: routineId.present ? routineId.value : this.routineId,
        targetKind: targetKind ?? this.targetKind,
        actionType: actionType ?? this.actionType,
        fromTitle: fromTitle ?? this.fromTitle,
        toTitle: toTitle.present ? toTitle.value : this.toTitle,
        reason: reason.present ? reason.value : this.reason,
        painArea: painArea.present ? painArea.value : this.painArea,
        followUp: followUp.present ? followUp.value : this.followUp,
        notes: notes ?? this.notes,
        createdAt: createdAt ?? this.createdAt,
      );
  RoutineActionLog copyWithCompanion(RoutineActionLogsCompanion data) {
    return RoutineActionLog(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      targetKind:
          data.targetKind.present ? data.targetKind.value : this.targetKind,
      actionType:
          data.actionType.present ? data.actionType.value : this.actionType,
      fromTitle: data.fromTitle.present ? data.fromTitle.value : this.fromTitle,
      toTitle: data.toTitle.present ? data.toTitle.value : this.toTitle,
      reason: data.reason.present ? data.reason.value : this.reason,
      painArea: data.painArea.present ? data.painArea.value : this.painArea,
      followUp: data.followUp.present ? data.followUp.value : this.followUp,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineActionLog(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('routineId: $routineId, ')
          ..write('targetKind: $targetKind, ')
          ..write('actionType: $actionType, ')
          ..write('fromTitle: $fromTitle, ')
          ..write('toTitle: $toTitle, ')
          ..write('reason: $reason, ')
          ..write('painArea: $painArea, ')
          ..write('followUp: $followUp, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      routineId,
      targetKind,
      actionType,
      fromTitle,
      toTitle,
      reason,
      painArea,
      followUp,
      notes,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineActionLog &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.routineId == this.routineId &&
          other.targetKind == this.targetKind &&
          other.actionType == this.actionType &&
          other.fromTitle == this.fromTitle &&
          other.toTitle == this.toTitle &&
          other.reason == this.reason &&
          other.painArea == this.painArea &&
          other.followUp == this.followUp &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt);
}

class RoutineActionLogsCompanion extends UpdateCompanion<RoutineActionLog> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<int?> routineId;
  final Value<String> targetKind;
  final Value<String> actionType;
  final Value<String> fromTitle;
  final Value<String?> toTitle;
  final Value<String?> reason;
  final Value<String?> painArea;
  final Value<String?> followUp;
  final Value<String> notes;
  final Value<DateTime> createdAt;
  const RoutineActionLogsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.routineId = const Value.absent(),
    this.targetKind = const Value.absent(),
    this.actionType = const Value.absent(),
    this.fromTitle = const Value.absent(),
    this.toTitle = const Value.absent(),
    this.reason = const Value.absent(),
    this.painArea = const Value.absent(),
    this.followUp = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RoutineActionLogsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    this.routineId = const Value.absent(),
    required String targetKind,
    required String actionType,
    required String fromTitle,
    this.toTitle = const Value.absent(),
    this.reason = const Value.absent(),
    this.painArea = const Value.absent(),
    this.followUp = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : dateKey = Value(dateKey),
        targetKind = Value(targetKind),
        actionType = Value(actionType),
        fromTitle = Value(fromTitle);
  static Insertable<RoutineActionLog> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<int>? routineId,
    Expression<String>? targetKind,
    Expression<String>? actionType,
    Expression<String>? fromTitle,
    Expression<String>? toTitle,
    Expression<String>? reason,
    Expression<String>? painArea,
    Expression<String>? followUp,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (routineId != null) 'routine_id': routineId,
      if (targetKind != null) 'target_kind': targetKind,
      if (actionType != null) 'action_type': actionType,
      if (fromTitle != null) 'from_title': fromTitle,
      if (toTitle != null) 'to_title': toTitle,
      if (reason != null) 'reason': reason,
      if (painArea != null) 'pain_area': painArea,
      if (followUp != null) 'follow_up': followUp,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RoutineActionLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<int?>? routineId,
      Value<String>? targetKind,
      Value<String>? actionType,
      Value<String>? fromTitle,
      Value<String?>? toTitle,
      Value<String?>? reason,
      Value<String?>? painArea,
      Value<String?>? followUp,
      Value<String>? notes,
      Value<DateTime>? createdAt}) {
    return RoutineActionLogsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      routineId: routineId ?? this.routineId,
      targetKind: targetKind ?? this.targetKind,
      actionType: actionType ?? this.actionType,
      fromTitle: fromTitle ?? this.fromTitle,
      toTitle: toTitle ?? this.toTitle,
      reason: reason ?? this.reason,
      painArea: painArea ?? this.painArea,
      followUp: followUp ?? this.followUp,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (targetKind.present) {
      map['target_kind'] = Variable<String>(targetKind.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (fromTitle.present) {
      map['from_title'] = Variable<String>(fromTitle.value);
    }
    if (toTitle.present) {
      map['to_title'] = Variable<String>(toTitle.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (painArea.present) {
      map['pain_area'] = Variable<String>(painArea.value);
    }
    if (followUp.present) {
      map['follow_up'] = Variable<String>(followUp.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineActionLogsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('routineId: $routineId, ')
          ..write('targetKind: $targetKind, ')
          ..write('actionType: $actionType, ')
          ..write('fromTitle: $fromTitle, ')
          ..write('toTitle: $toTitle, ')
          ..write('reason: $reason, ')
          ..write('painArea: $painArea, ')
          ..write('followUp: $followUp, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $RoutineTemplatesTable extends RoutineTemplates
    with TableInfo<$RoutineTemplatesTable, RoutineTemplate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _workdayModeMeta =
      const VerificationMeta('workdayMode');
  @override
  late final GeneratedColumn<String> workdayMode = GeneratedColumn<String>(
      'workday_mode', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemsJsonMeta =
      const VerificationMeta('itemsJson');
  @override
  late final GeneratedColumn<String> itemsJson = GeneratedColumn<String>(
      'items_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, workdayMode, itemsJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_templates';
  @override
  VerificationContext validateIntegrity(Insertable<RoutineTemplate> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('workday_mode')) {
      context.handle(
          _workdayModeMeta,
          workdayMode.isAcceptableOrUnknown(
              data['workday_mode']!, _workdayModeMeta));
    } else if (isInserting) {
      context.missing(_workdayModeMeta);
    }
    if (data.containsKey('items_json')) {
      context.handle(_itemsJsonMeta,
          itemsJson.isAcceptableOrUnknown(data['items_json']!, _itemsJsonMeta));
    } else if (isInserting) {
      context.missing(_itemsJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineTemplate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineTemplate(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      workdayMode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}workday_mode'])!,
      itemsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}items_json'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RoutineTemplatesTable createAlias(String alias) {
    return $RoutineTemplatesTable(attachedDatabase, alias);
  }
}

class RoutineTemplate extends DataClass implements Insertable<RoutineTemplate> {
  final int id;
  final String workdayMode;
  final String itemsJson;
  final DateTime updatedAt;
  const RoutineTemplate(
      {required this.id,
      required this.workdayMode,
      required this.itemsJson,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['workday_mode'] = Variable<String>(workdayMode);
    map['items_json'] = Variable<String>(itemsJson);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RoutineTemplatesCompanion toCompanion(bool nullToAbsent) {
    return RoutineTemplatesCompanion(
      id: Value(id),
      workdayMode: Value(workdayMode),
      itemsJson: Value(itemsJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory RoutineTemplate.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineTemplate(
      id: serializer.fromJson<int>(json['id']),
      workdayMode: serializer.fromJson<String>(json['workdayMode']),
      itemsJson: serializer.fromJson<String>(json['itemsJson']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workdayMode': serializer.toJson<String>(workdayMode),
      'itemsJson': serializer.toJson<String>(itemsJson),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RoutineTemplate copyWith(
          {int? id,
          String? workdayMode,
          String? itemsJson,
          DateTime? updatedAt}) =>
      RoutineTemplate(
        id: id ?? this.id,
        workdayMode: workdayMode ?? this.workdayMode,
        itemsJson: itemsJson ?? this.itemsJson,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  RoutineTemplate copyWithCompanion(RoutineTemplatesCompanion data) {
    return RoutineTemplate(
      id: data.id.present ? data.id.value : this.id,
      workdayMode:
          data.workdayMode.present ? data.workdayMode.value : this.workdayMode,
      itemsJson: data.itemsJson.present ? data.itemsJson.value : this.itemsJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineTemplate(')
          ..write('id: $id, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workdayMode, itemsJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineTemplate &&
          other.id == this.id &&
          other.workdayMode == this.workdayMode &&
          other.itemsJson == this.itemsJson &&
          other.updatedAt == this.updatedAt);
}

class RoutineTemplatesCompanion extends UpdateCompanion<RoutineTemplate> {
  final Value<int> id;
  final Value<String> workdayMode;
  final Value<String> itemsJson;
  final Value<DateTime> updatedAt;
  const RoutineTemplatesCompanion({
    this.id = const Value.absent(),
    this.workdayMode = const Value.absent(),
    this.itemsJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RoutineTemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String workdayMode,
    required String itemsJson,
    this.updatedAt = const Value.absent(),
  })  : workdayMode = Value(workdayMode),
        itemsJson = Value(itemsJson);
  static Insertable<RoutineTemplate> custom({
    Expression<int>? id,
    Expression<String>? workdayMode,
    Expression<String>? itemsJson,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workdayMode != null) 'workday_mode': workdayMode,
      if (itemsJson != null) 'items_json': itemsJson,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RoutineTemplatesCompanion copyWith(
      {Value<int>? id,
      Value<String>? workdayMode,
      Value<String>? itemsJson,
      Value<DateTime>? updatedAt}) {
    return RoutineTemplatesCompanion(
      id: id ?? this.id,
      workdayMode: workdayMode ?? this.workdayMode,
      itemsJson: itemsJson ?? this.itemsJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workdayMode.present) {
      map['workday_mode'] = Variable<String>(workdayMode.value);
    }
    if (itemsJson.present) {
      map['items_json'] = Variable<String>(itemsJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('workdayMode: $workdayMode, ')
          ..write('itemsJson: $itemsJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $HydrationLogsTable extends HydrationLogs
    with TableInfo<$HydrationLogsTable, HydrationLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HydrationLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMlMeta =
      const VerificationMeta('amountMl');
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
      'amount_ml', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _loggedAtMeta =
      const VerificationMeta('loggedAt');
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
      'logged_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [id, dateKey, amountMl, loggedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hydration_logs';
  @override
  VerificationContext validateIntegrity(Insertable<HydrationLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('amount_ml')) {
      context.handle(_amountMlMeta,
          amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta));
    } else if (isInserting) {
      context.missing(_amountMlMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(_loggedAtMeta,
          loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HydrationLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HydrationLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      amountMl: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}amount_ml'])!,
      loggedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}logged_at'])!,
    );
  }

  @override
  $HydrationLogsTable createAlias(String alias) {
    return $HydrationLogsTable(attachedDatabase, alias);
  }
}

class HydrationLog extends DataClass implements Insertable<HydrationLog> {
  final int id;
  final String dateKey;
  final int amountMl;
  final DateTime loggedAt;
  const HydrationLog(
      {required this.id,
      required this.dateKey,
      required this.amountMl,
      required this.loggedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['amount_ml'] = Variable<int>(amountMl);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    return map;
  }

  HydrationLogsCompanion toCompanion(bool nullToAbsent) {
    return HydrationLogsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      amountMl: Value(amountMl),
      loggedAt: Value(loggedAt),
    );
  }

  factory HydrationLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HydrationLog(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      amountMl: serializer.fromJson<int>(json['amountMl']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'amountMl': serializer.toJson<int>(amountMl),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
    };
  }

  HydrationLog copyWith(
          {int? id, String? dateKey, int? amountMl, DateTime? loggedAt}) =>
      HydrationLog(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        amountMl: amountMl ?? this.amountMl,
        loggedAt: loggedAt ?? this.loggedAt,
      );
  HydrationLog copyWithCompanion(HydrationLogsCompanion data) {
    return HydrationLog(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HydrationLog(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('amountMl: $amountMl, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dateKey, amountMl, loggedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HydrationLog &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.amountMl == this.amountMl &&
          other.loggedAt == this.loggedAt);
}

class HydrationLogsCompanion extends UpdateCompanion<HydrationLog> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<int> amountMl;
  final Value<DateTime> loggedAt;
  const HydrationLogsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.loggedAt = const Value.absent(),
  });
  HydrationLogsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required int amountMl,
    this.loggedAt = const Value.absent(),
  })  : dateKey = Value(dateKey),
        amountMl = Value(amountMl);
  static Insertable<HydrationLog> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<int>? amountMl,
    Expression<DateTime>? loggedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (amountMl != null) 'amount_ml': amountMl,
      if (loggedAt != null) 'logged_at': loggedAt,
    });
  }

  HydrationLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<int>? amountMl,
      Value<DateTime>? loggedAt}) {
    return HydrationLogsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      amountMl: amountMl ?? this.amountMl,
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HydrationLogsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('amountMl: $amountMl, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }
}

class $SleepLogsTable extends SleepLogs
    with TableInfo<$SleepLogsTable, SleepLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bedTimeMeta =
      const VerificationMeta('bedTime');
  @override
  late final GeneratedColumn<DateTime> bedTime = GeneratedColumn<DateTime>(
      'bed_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _wakeTimeMeta =
      const VerificationMeta('wakeTime');
  @override
  late final GeneratedColumn<DateTime> wakeTime = GeneratedColumn<DateTime>(
      'wake_time', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _durationMinutesMeta =
      const VerificationMeta('durationMinutes');
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
      'duration_minutes', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _qualityScoreMeta =
      const VerificationMeta('qualityScore');
  @override
  late final GeneratedColumn<int> qualityScore = GeneratedColumn<int>(
      'quality_score', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
      'notes', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant(''));
  @override
  List<GeneratedColumn> get $columns =>
      [id, dateKey, bedTime, wakeTime, durationMinutes, qualityScore, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_logs';
  @override
  VerificationContext validateIntegrity(Insertable<SleepLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('bed_time')) {
      context.handle(_bedTimeMeta,
          bedTime.isAcceptableOrUnknown(data['bed_time']!, _bedTimeMeta));
    } else if (isInserting) {
      context.missing(_bedTimeMeta);
    }
    if (data.containsKey('wake_time')) {
      context.handle(_wakeTimeMeta,
          wakeTime.isAcceptableOrUnknown(data['wake_time']!, _wakeTimeMeta));
    } else if (isInserting) {
      context.missing(_wakeTimeMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
          _durationMinutesMeta,
          durationMinutes.isAcceptableOrUnknown(
              data['duration_minutes']!, _durationMinutesMeta));
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('quality_score')) {
      context.handle(
          _qualityScoreMeta,
          qualityScore.isAcceptableOrUnknown(
              data['quality_score']!, _qualityScoreMeta));
    } else if (isInserting) {
      context.missing(_qualityScoreMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
          _notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      bedTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}bed_time'])!,
      wakeTime: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}wake_time'])!,
      durationMinutes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_minutes'])!,
      qualityScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}quality_score'])!,
      notes: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
    );
  }

  @override
  $SleepLogsTable createAlias(String alias) {
    return $SleepLogsTable(attachedDatabase, alias);
  }
}

class SleepLog extends DataClass implements Insertable<SleepLog> {
  final int id;
  final String dateKey;
  final DateTime bedTime;
  final DateTime wakeTime;
  final int durationMinutes;
  final int qualityScore;
  final String notes;
  const SleepLog(
      {required this.id,
      required this.dateKey,
      required this.bedTime,
      required this.wakeTime,
      required this.durationMinutes,
      required this.qualityScore,
      required this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['bed_time'] = Variable<DateTime>(bedTime);
    map['wake_time'] = Variable<DateTime>(wakeTime);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['quality_score'] = Variable<int>(qualityScore);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  SleepLogsCompanion toCompanion(bool nullToAbsent) {
    return SleepLogsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      bedTime: Value(bedTime),
      wakeTime: Value(wakeTime),
      durationMinutes: Value(durationMinutes),
      qualityScore: Value(qualityScore),
      notes: Value(notes),
    );
  }

  factory SleepLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepLog(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      bedTime: serializer.fromJson<DateTime>(json['bedTime']),
      wakeTime: serializer.fromJson<DateTime>(json['wakeTime']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      qualityScore: serializer.fromJson<int>(json['qualityScore']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'bedTime': serializer.toJson<DateTime>(bedTime),
      'wakeTime': serializer.toJson<DateTime>(wakeTime),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'qualityScore': serializer.toJson<int>(qualityScore),
      'notes': serializer.toJson<String>(notes),
    };
  }

  SleepLog copyWith(
          {int? id,
          String? dateKey,
          DateTime? bedTime,
          DateTime? wakeTime,
          int? durationMinutes,
          int? qualityScore,
          String? notes}) =>
      SleepLog(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        bedTime: bedTime ?? this.bedTime,
        wakeTime: wakeTime ?? this.wakeTime,
        durationMinutes: durationMinutes ?? this.durationMinutes,
        qualityScore: qualityScore ?? this.qualityScore,
        notes: notes ?? this.notes,
      );
  SleepLog copyWithCompanion(SleepLogsCompanion data) {
    return SleepLog(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      bedTime: data.bedTime.present ? data.bedTime.value : this.bedTime,
      wakeTime: data.wakeTime.present ? data.wakeTime.value : this.wakeTime,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      qualityScore: data.qualityScore.present
          ? data.qualityScore.value
          : this.qualityScore,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepLog(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('bedTime: $bedTime, ')
          ..write('wakeTime: $wakeTime, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('qualityScore: $qualityScore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, dateKey, bedTime, wakeTime, durationMinutes, qualityScore, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepLog &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.bedTime == this.bedTime &&
          other.wakeTime == this.wakeTime &&
          other.durationMinutes == this.durationMinutes &&
          other.qualityScore == this.qualityScore &&
          other.notes == this.notes);
}

class SleepLogsCompanion extends UpdateCompanion<SleepLog> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<DateTime> bedTime;
  final Value<DateTime> wakeTime;
  final Value<int> durationMinutes;
  final Value<int> qualityScore;
  final Value<String> notes;
  const SleepLogsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.bedTime = const Value.absent(),
    this.wakeTime = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.qualityScore = const Value.absent(),
    this.notes = const Value.absent(),
  });
  SleepLogsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required DateTime bedTime,
    required DateTime wakeTime,
    required int durationMinutes,
    required int qualityScore,
    this.notes = const Value.absent(),
  })  : dateKey = Value(dateKey),
        bedTime = Value(bedTime),
        wakeTime = Value(wakeTime),
        durationMinutes = Value(durationMinutes),
        qualityScore = Value(qualityScore);
  static Insertable<SleepLog> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<DateTime>? bedTime,
    Expression<DateTime>? wakeTime,
    Expression<int>? durationMinutes,
    Expression<int>? qualityScore,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (bedTime != null) 'bed_time': bedTime,
      if (wakeTime != null) 'wake_time': wakeTime,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (qualityScore != null) 'quality_score': qualityScore,
      if (notes != null) 'notes': notes,
    });
  }

  SleepLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<DateTime>? bedTime,
      Value<DateTime>? wakeTime,
      Value<int>? durationMinutes,
      Value<int>? qualityScore,
      Value<String>? notes}) {
    return SleepLogsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      bedTime: bedTime ?? this.bedTime,
      wakeTime: wakeTime ?? this.wakeTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      qualityScore: qualityScore ?? this.qualityScore,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (bedTime.present) {
      map['bed_time'] = Variable<DateTime>(bedTime.value);
    }
    if (wakeTime.present) {
      map['wake_time'] = Variable<DateTime>(wakeTime.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (qualityScore.present) {
      map['quality_score'] = Variable<int>(qualityScore.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepLogsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('bedTime: $bedTime, ')
          ..write('wakeTime: $wakeTime, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('qualityScore: $qualityScore, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $BodyMeasurementsTable extends BodyMeasurements
    with TableInfo<$BodyMeasurementsTable, BodyMeasurement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyMeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _weightKgX10Meta =
      const VerificationMeta('weightKgX10');
  @override
  late final GeneratedColumn<int> weightKgX10 = GeneratedColumn<int>(
      'weight_kg_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _heightCmX10Meta =
      const VerificationMeta('heightCmX10');
  @override
  late final GeneratedColumn<int> heightCmX10 = GeneratedColumn<int>(
      'height_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _waistCmX10Meta =
      const VerificationMeta('waistCmX10');
  @override
  late final GeneratedColumn<int> waistCmX10 = GeneratedColumn<int>(
      'waist_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _chestCmX10Meta =
      const VerificationMeta('chestCmX10');
  @override
  late final GeneratedColumn<int> chestCmX10 = GeneratedColumn<int>(
      'chest_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _armCmX10Meta =
      const VerificationMeta('armCmX10');
  @override
  late final GeneratedColumn<int> armCmX10 = GeneratedColumn<int>(
      'arm_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _thighCmX10Meta =
      const VerificationMeta('thighCmX10');
  @override
  late final GeneratedColumn<int> thighCmX10 = GeneratedColumn<int>(
      'thigh_cm_x10', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _photoPathMeta =
      const VerificationMeta('photoPath');
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
      'photo_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dataSourceMeta =
      const VerificationMeta('dataSource');
  @override
  late final GeneratedColumn<String> dataSource = GeneratedColumn<String>(
      'data_source', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('user_entered'));
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        weightKgX10,
        heightCmX10,
        waistCmX10,
        chestCmX10,
        armCmX10,
        thighCmX10,
        photoPath,
        dataSource,
        recordedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_measurements';
  @override
  VerificationContext validateIntegrity(Insertable<BodyMeasurement> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('weight_kg_x10')) {
      context.handle(
          _weightKgX10Meta,
          weightKgX10.isAcceptableOrUnknown(
              data['weight_kg_x10']!, _weightKgX10Meta));
    }
    if (data.containsKey('height_cm_x10')) {
      context.handle(
          _heightCmX10Meta,
          heightCmX10.isAcceptableOrUnknown(
              data['height_cm_x10']!, _heightCmX10Meta));
    }
    if (data.containsKey('waist_cm_x10')) {
      context.handle(
          _waistCmX10Meta,
          waistCmX10.isAcceptableOrUnknown(
              data['waist_cm_x10']!, _waistCmX10Meta));
    }
    if (data.containsKey('chest_cm_x10')) {
      context.handle(
          _chestCmX10Meta,
          chestCmX10.isAcceptableOrUnknown(
              data['chest_cm_x10']!, _chestCmX10Meta));
    }
    if (data.containsKey('arm_cm_x10')) {
      context.handle(_armCmX10Meta,
          armCmX10.isAcceptableOrUnknown(data['arm_cm_x10']!, _armCmX10Meta));
    }
    if (data.containsKey('thigh_cm_x10')) {
      context.handle(
          _thighCmX10Meta,
          thighCmX10.isAcceptableOrUnknown(
              data['thigh_cm_x10']!, _thighCmX10Meta));
    }
    if (data.containsKey('photo_path')) {
      context.handle(_photoPathMeta,
          photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta));
    }
    if (data.containsKey('data_source')) {
      context.handle(
          _dataSourceMeta,
          dataSource.isAcceptableOrUnknown(
              data['data_source']!, _dataSourceMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyMeasurement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyMeasurement(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      weightKgX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weight_kg_x10']),
      heightCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}height_cm_x10']),
      waistCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}waist_cm_x10']),
      chestCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}chest_cm_x10']),
      armCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}arm_cm_x10']),
      thighCmX10: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}thigh_cm_x10']),
      photoPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}photo_path']),
      dataSource: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_source'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
    );
  }

  @override
  $BodyMeasurementsTable createAlias(String alias) {
    return $BodyMeasurementsTable(attachedDatabase, alias);
  }
}

class BodyMeasurement extends DataClass implements Insertable<BodyMeasurement> {
  final int id;
  final String dateKey;
  final int? weightKgX10;
  final int? heightCmX10;
  final int? waistCmX10;
  final int? chestCmX10;
  final int? armCmX10;
  final int? thighCmX10;
  final String? photoPath;
  final String dataSource;
  final DateTime recordedAt;
  const BodyMeasurement(
      {required this.id,
      required this.dateKey,
      this.weightKgX10,
      this.heightCmX10,
      this.waistCmX10,
      this.chestCmX10,
      this.armCmX10,
      this.thighCmX10,
      this.photoPath,
      required this.dataSource,
      required this.recordedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    if (!nullToAbsent || weightKgX10 != null) {
      map['weight_kg_x10'] = Variable<int>(weightKgX10);
    }
    if (!nullToAbsent || heightCmX10 != null) {
      map['height_cm_x10'] = Variable<int>(heightCmX10);
    }
    if (!nullToAbsent || waistCmX10 != null) {
      map['waist_cm_x10'] = Variable<int>(waistCmX10);
    }
    if (!nullToAbsent || chestCmX10 != null) {
      map['chest_cm_x10'] = Variable<int>(chestCmX10);
    }
    if (!nullToAbsent || armCmX10 != null) {
      map['arm_cm_x10'] = Variable<int>(armCmX10);
    }
    if (!nullToAbsent || thighCmX10 != null) {
      map['thigh_cm_x10'] = Variable<int>(thighCmX10);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['data_source'] = Variable<String>(dataSource);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  BodyMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return BodyMeasurementsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      weightKgX10: weightKgX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKgX10),
      heightCmX10: heightCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCmX10),
      waistCmX10: waistCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(waistCmX10),
      chestCmX10: chestCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(chestCmX10),
      armCmX10: armCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(armCmX10),
      thighCmX10: thighCmX10 == null && nullToAbsent
          ? const Value.absent()
          : Value(thighCmX10),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      dataSource: Value(dataSource),
      recordedAt: Value(recordedAt),
    );
  }

  factory BodyMeasurement.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyMeasurement(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      weightKgX10: serializer.fromJson<int?>(json['weightKgX10']),
      heightCmX10: serializer.fromJson<int?>(json['heightCmX10']),
      waistCmX10: serializer.fromJson<int?>(json['waistCmX10']),
      chestCmX10: serializer.fromJson<int?>(json['chestCmX10']),
      armCmX10: serializer.fromJson<int?>(json['armCmX10']),
      thighCmX10: serializer.fromJson<int?>(json['thighCmX10']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      dataSource: serializer.fromJson<String>(json['dataSource']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'weightKgX10': serializer.toJson<int?>(weightKgX10),
      'heightCmX10': serializer.toJson<int?>(heightCmX10),
      'waistCmX10': serializer.toJson<int?>(waistCmX10),
      'chestCmX10': serializer.toJson<int?>(chestCmX10),
      'armCmX10': serializer.toJson<int?>(armCmX10),
      'thighCmX10': serializer.toJson<int?>(thighCmX10),
      'photoPath': serializer.toJson<String?>(photoPath),
      'dataSource': serializer.toJson<String>(dataSource),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  BodyMeasurement copyWith(
          {int? id,
          String? dateKey,
          Value<int?> weightKgX10 = const Value.absent(),
          Value<int?> heightCmX10 = const Value.absent(),
          Value<int?> waistCmX10 = const Value.absent(),
          Value<int?> chestCmX10 = const Value.absent(),
          Value<int?> armCmX10 = const Value.absent(),
          Value<int?> thighCmX10 = const Value.absent(),
          Value<String?> photoPath = const Value.absent(),
          String? dataSource,
          DateTime? recordedAt}) =>
      BodyMeasurement(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        weightKgX10: weightKgX10.present ? weightKgX10.value : this.weightKgX10,
        heightCmX10: heightCmX10.present ? heightCmX10.value : this.heightCmX10,
        waistCmX10: waistCmX10.present ? waistCmX10.value : this.waistCmX10,
        chestCmX10: chestCmX10.present ? chestCmX10.value : this.chestCmX10,
        armCmX10: armCmX10.present ? armCmX10.value : this.armCmX10,
        thighCmX10: thighCmX10.present ? thighCmX10.value : this.thighCmX10,
        photoPath: photoPath.present ? photoPath.value : this.photoPath,
        dataSource: dataSource ?? this.dataSource,
        recordedAt: recordedAt ?? this.recordedAt,
      );
  BodyMeasurement copyWithCompanion(BodyMeasurementsCompanion data) {
    return BodyMeasurement(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      weightKgX10:
          data.weightKgX10.present ? data.weightKgX10.value : this.weightKgX10,
      heightCmX10:
          data.heightCmX10.present ? data.heightCmX10.value : this.heightCmX10,
      waistCmX10:
          data.waistCmX10.present ? data.waistCmX10.value : this.waistCmX10,
      chestCmX10:
          data.chestCmX10.present ? data.chestCmX10.value : this.chestCmX10,
      armCmX10: data.armCmX10.present ? data.armCmX10.value : this.armCmX10,
      thighCmX10:
          data.thighCmX10.present ? data.thighCmX10.value : this.thighCmX10,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      dataSource:
          data.dataSource.present ? data.dataSource.value : this.dataSource,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyMeasurement(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('heightCmX10: $heightCmX10, ')
          ..write('waistCmX10: $waistCmX10, ')
          ..write('chestCmX10: $chestCmX10, ')
          ..write('armCmX10: $armCmX10, ')
          ..write('thighCmX10: $thighCmX10, ')
          ..write('photoPath: $photoPath, ')
          ..write('dataSource: $dataSource, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      weightKgX10,
      heightCmX10,
      waistCmX10,
      chestCmX10,
      armCmX10,
      thighCmX10,
      photoPath,
      dataSource,
      recordedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyMeasurement &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.weightKgX10 == this.weightKgX10 &&
          other.heightCmX10 == this.heightCmX10 &&
          other.waistCmX10 == this.waistCmX10 &&
          other.chestCmX10 == this.chestCmX10 &&
          other.armCmX10 == this.armCmX10 &&
          other.thighCmX10 == this.thighCmX10 &&
          other.photoPath == this.photoPath &&
          other.dataSource == this.dataSource &&
          other.recordedAt == this.recordedAt);
}

class BodyMeasurementsCompanion extends UpdateCompanion<BodyMeasurement> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<int?> weightKgX10;
  final Value<int?> heightCmX10;
  final Value<int?> waistCmX10;
  final Value<int?> chestCmX10;
  final Value<int?> armCmX10;
  final Value<int?> thighCmX10;
  final Value<String?> photoPath;
  final Value<String> dataSource;
  final Value<DateTime> recordedAt;
  const BodyMeasurementsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.weightKgX10 = const Value.absent(),
    this.heightCmX10 = const Value.absent(),
    this.waistCmX10 = const Value.absent(),
    this.chestCmX10 = const Value.absent(),
    this.armCmX10 = const Value.absent(),
    this.thighCmX10 = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.recordedAt = const Value.absent(),
  });
  BodyMeasurementsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    this.weightKgX10 = const Value.absent(),
    this.heightCmX10 = const Value.absent(),
    this.waistCmX10 = const Value.absent(),
    this.chestCmX10 = const Value.absent(),
    this.armCmX10 = const Value.absent(),
    this.thighCmX10 = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.recordedAt = const Value.absent(),
  }) : dateKey = Value(dateKey);
  static Insertable<BodyMeasurement> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<int>? weightKgX10,
    Expression<int>? heightCmX10,
    Expression<int>? waistCmX10,
    Expression<int>? chestCmX10,
    Expression<int>? armCmX10,
    Expression<int>? thighCmX10,
    Expression<String>? photoPath,
    Expression<String>? dataSource,
    Expression<DateTime>? recordedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (weightKgX10 != null) 'weight_kg_x10': weightKgX10,
      if (heightCmX10 != null) 'height_cm_x10': heightCmX10,
      if (waistCmX10 != null) 'waist_cm_x10': waistCmX10,
      if (chestCmX10 != null) 'chest_cm_x10': chestCmX10,
      if (armCmX10 != null) 'arm_cm_x10': armCmX10,
      if (thighCmX10 != null) 'thigh_cm_x10': thighCmX10,
      if (photoPath != null) 'photo_path': photoPath,
      if (dataSource != null) 'data_source': dataSource,
      if (recordedAt != null) 'recorded_at': recordedAt,
    });
  }

  BodyMeasurementsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<int?>? weightKgX10,
      Value<int?>? heightCmX10,
      Value<int?>? waistCmX10,
      Value<int?>? chestCmX10,
      Value<int?>? armCmX10,
      Value<int?>? thighCmX10,
      Value<String?>? photoPath,
      Value<String>? dataSource,
      Value<DateTime>? recordedAt}) {
    return BodyMeasurementsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      weightKgX10: weightKgX10 ?? this.weightKgX10,
      heightCmX10: heightCmX10 ?? this.heightCmX10,
      waistCmX10: waistCmX10 ?? this.waistCmX10,
      chestCmX10: chestCmX10 ?? this.chestCmX10,
      armCmX10: armCmX10 ?? this.armCmX10,
      thighCmX10: thighCmX10 ?? this.thighCmX10,
      photoPath: photoPath ?? this.photoPath,
      dataSource: dataSource ?? this.dataSource,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (weightKgX10.present) {
      map['weight_kg_x10'] = Variable<int>(weightKgX10.value);
    }
    if (heightCmX10.present) {
      map['height_cm_x10'] = Variable<int>(heightCmX10.value);
    }
    if (waistCmX10.present) {
      map['waist_cm_x10'] = Variable<int>(waistCmX10.value);
    }
    if (chestCmX10.present) {
      map['chest_cm_x10'] = Variable<int>(chestCmX10.value);
    }
    if (armCmX10.present) {
      map['arm_cm_x10'] = Variable<int>(armCmX10.value);
    }
    if (thighCmX10.present) {
      map['thigh_cm_x10'] = Variable<int>(thighCmX10.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (dataSource.present) {
      map['data_source'] = Variable<String>(dataSource.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyMeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('weightKgX10: $weightKgX10, ')
          ..write('heightCmX10: $heightCmX10, ')
          ..write('waistCmX10: $waistCmX10, ')
          ..write('chestCmX10: $chestCmX10, ')
          ..write('armCmX10: $armCmX10, ')
          ..write('thighCmX10: $thighCmX10, ')
          ..write('photoPath: $photoPath, ')
          ..write('dataSource: $dataSource, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }
}

class $RecommendationLogsTable extends RecommendationLogs
    with TableInfo<$RecommendationLogsTable, RecommendationLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecommendationLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
      'kind', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
      'reason', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _dataUsedMeta =
      const VerificationMeta('dataUsed');
  @override
  late final GeneratedColumn<String> dataUsed = GeneratedColumn<String>(
      'data_used', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _targetComparisonMeta =
      const VerificationMeta('targetComparison');
  @override
  late final GeneratedColumn<String> targetComparison = GeneratedColumn<String>(
      'target_comparison', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _priorityMeta =
      const VerificationMeta('priority');
  @override
  late final GeneratedColumn<int> priority = GeneratedColumn<int>(
      'priority', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _estimatedDurationMinutesMeta =
      const VerificationMeta('estimatedDurationMinutes');
  @override
  late final GeneratedColumn<int> estimatedDurationMinutes =
      GeneratedColumn<int>('estimated_duration_minutes', aliasedName, true,
          type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('pending'));
  static const VerificationMeta _alternativesJsonMeta =
      const VerificationMeta('alternativesJson');
  @override
  late final GeneratedColumn<String> alternativesJson = GeneratedColumn<String>(
      'alternatives_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _evaluationOutcomeMeta =
      const VerificationMeta('evaluationOutcome');
  @override
  late final GeneratedColumn<String> evaluationOutcome =
      GeneratedColumn<String>('evaluation_outcome', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        dateKey,
        kind,
        title,
        reason,
        dataUsed,
        targetComparison,
        priority,
        estimatedDurationMinutes,
        status,
        alternativesJson,
        evaluationOutcome,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendation_logs';
  @override
  VerificationContext validateIntegrity(Insertable<RecommendationLog> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
          _kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta,
          reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('data_used')) {
      context.handle(_dataUsedMeta,
          dataUsed.isAcceptableOrUnknown(data['data_used']!, _dataUsedMeta));
    } else if (isInserting) {
      context.missing(_dataUsedMeta);
    }
    if (data.containsKey('target_comparison')) {
      context.handle(
          _targetComparisonMeta,
          targetComparison.isAcceptableOrUnknown(
              data['target_comparison']!, _targetComparisonMeta));
    } else if (isInserting) {
      context.missing(_targetComparisonMeta);
    }
    if (data.containsKey('priority')) {
      context.handle(_priorityMeta,
          priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta));
    }
    if (data.containsKey('estimated_duration_minutes')) {
      context.handle(
          _estimatedDurationMinutesMeta,
          estimatedDurationMinutes.isAcceptableOrUnknown(
              data['estimated_duration_minutes']!,
              _estimatedDurationMinutesMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    }
    if (data.containsKey('alternatives_json')) {
      context.handle(
          _alternativesJsonMeta,
          alternativesJson.isAcceptableOrUnknown(
              data['alternatives_json']!, _alternativesJsonMeta));
    }
    if (data.containsKey('evaluation_outcome')) {
      context.handle(
          _evaluationOutcomeMeta,
          evaluationOutcome.isAcceptableOrUnknown(
              data['evaluation_outcome']!, _evaluationOutcomeMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecommendationLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationLog(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      kind: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      reason: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}reason'])!,
      dataUsed: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}data_used'])!,
      targetComparison: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}target_comparison'])!,
      priority: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}priority'])!,
      estimatedDurationMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int,
          data['${effectivePrefix}estimated_duration_minutes']),
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      alternativesJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}alternatives_json'])!,
      evaluationOutcome: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}evaluation_outcome']),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RecommendationLogsTable createAlias(String alias) {
    return $RecommendationLogsTable(attachedDatabase, alias);
  }
}

class RecommendationLog extends DataClass
    implements Insertable<RecommendationLog> {
  final int id;
  final String dateKey;
  final String kind;
  final String title;
  final String reason;
  final String dataUsed;
  final String targetComparison;
  final int priority;
  final int? estimatedDurationMinutes;
  final String status;
  final String alternativesJson;
  final String? evaluationOutcome;
  final DateTime createdAt;
  const RecommendationLog(
      {required this.id,
      required this.dateKey,
      required this.kind,
      required this.title,
      required this.reason,
      required this.dataUsed,
      required this.targetComparison,
      required this.priority,
      this.estimatedDurationMinutes,
      required this.status,
      required this.alternativesJson,
      this.evaluationOutcome,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date_key'] = Variable<String>(dateKey);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['reason'] = Variable<String>(reason);
    map['data_used'] = Variable<String>(dataUsed);
    map['target_comparison'] = Variable<String>(targetComparison);
    map['priority'] = Variable<int>(priority);
    if (!nullToAbsent || estimatedDurationMinutes != null) {
      map['estimated_duration_minutes'] =
          Variable<int>(estimatedDurationMinutes);
    }
    map['status'] = Variable<String>(status);
    map['alternatives_json'] = Variable<String>(alternativesJson);
    if (!nullToAbsent || evaluationOutcome != null) {
      map['evaluation_outcome'] = Variable<String>(evaluationOutcome);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RecommendationLogsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationLogsCompanion(
      id: Value(id),
      dateKey: Value(dateKey),
      kind: Value(kind),
      title: Value(title),
      reason: Value(reason),
      dataUsed: Value(dataUsed),
      targetComparison: Value(targetComparison),
      priority: Value(priority),
      estimatedDurationMinutes: estimatedDurationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDurationMinutes),
      status: Value(status),
      alternativesJson: Value(alternativesJson),
      evaluationOutcome: evaluationOutcome == null && nullToAbsent
          ? const Value.absent()
          : Value(evaluationOutcome),
      createdAt: Value(createdAt),
    );
  }

  factory RecommendationLog.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationLog(
      id: serializer.fromJson<int>(json['id']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      reason: serializer.fromJson<String>(json['reason']),
      dataUsed: serializer.fromJson<String>(json['dataUsed']),
      targetComparison: serializer.fromJson<String>(json['targetComparison']),
      priority: serializer.fromJson<int>(json['priority']),
      estimatedDurationMinutes:
          serializer.fromJson<int?>(json['estimatedDurationMinutes']),
      status: serializer.fromJson<String>(json['status']),
      alternativesJson: serializer.fromJson<String>(json['alternativesJson']),
      evaluationOutcome:
          serializer.fromJson<String?>(json['evaluationOutcome']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'dateKey': serializer.toJson<String>(dateKey),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'reason': serializer.toJson<String>(reason),
      'dataUsed': serializer.toJson<String>(dataUsed),
      'targetComparison': serializer.toJson<String>(targetComparison),
      'priority': serializer.toJson<int>(priority),
      'estimatedDurationMinutes':
          serializer.toJson<int?>(estimatedDurationMinutes),
      'status': serializer.toJson<String>(status),
      'alternativesJson': serializer.toJson<String>(alternativesJson),
      'evaluationOutcome': serializer.toJson<String?>(evaluationOutcome),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RecommendationLog copyWith(
          {int? id,
          String? dateKey,
          String? kind,
          String? title,
          String? reason,
          String? dataUsed,
          String? targetComparison,
          int? priority,
          Value<int?> estimatedDurationMinutes = const Value.absent(),
          String? status,
          String? alternativesJson,
          Value<String?> evaluationOutcome = const Value.absent(),
          DateTime? createdAt}) =>
      RecommendationLog(
        id: id ?? this.id,
        dateKey: dateKey ?? this.dateKey,
        kind: kind ?? this.kind,
        title: title ?? this.title,
        reason: reason ?? this.reason,
        dataUsed: dataUsed ?? this.dataUsed,
        targetComparison: targetComparison ?? this.targetComparison,
        priority: priority ?? this.priority,
        estimatedDurationMinutes: estimatedDurationMinutes.present
            ? estimatedDurationMinutes.value
            : this.estimatedDurationMinutes,
        status: status ?? this.status,
        alternativesJson: alternativesJson ?? this.alternativesJson,
        evaluationOutcome: evaluationOutcome.present
            ? evaluationOutcome.value
            : this.evaluationOutcome,
        createdAt: createdAt ?? this.createdAt,
      );
  RecommendationLog copyWithCompanion(RecommendationLogsCompanion data) {
    return RecommendationLog(
      id: data.id.present ? data.id.value : this.id,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      reason: data.reason.present ? data.reason.value : this.reason,
      dataUsed: data.dataUsed.present ? data.dataUsed.value : this.dataUsed,
      targetComparison: data.targetComparison.present
          ? data.targetComparison.value
          : this.targetComparison,
      priority: data.priority.present ? data.priority.value : this.priority,
      estimatedDurationMinutes: data.estimatedDurationMinutes.present
          ? data.estimatedDurationMinutes.value
          : this.estimatedDurationMinutes,
      status: data.status.present ? data.status.value : this.status,
      alternativesJson: data.alternativesJson.present
          ? data.alternativesJson.value
          : this.alternativesJson,
      evaluationOutcome: data.evaluationOutcome.present
          ? data.evaluationOutcome.value
          : this.evaluationOutcome,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationLog(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('reason: $reason, ')
          ..write('dataUsed: $dataUsed, ')
          ..write('targetComparison: $targetComparison, ')
          ..write('priority: $priority, ')
          ..write('estimatedDurationMinutes: $estimatedDurationMinutes, ')
          ..write('status: $status, ')
          ..write('alternativesJson: $alternativesJson, ')
          ..write('evaluationOutcome: $evaluationOutcome, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      dateKey,
      kind,
      title,
      reason,
      dataUsed,
      targetComparison,
      priority,
      estimatedDurationMinutes,
      status,
      alternativesJson,
      evaluationOutcome,
      createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationLog &&
          other.id == this.id &&
          other.dateKey == this.dateKey &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.reason == this.reason &&
          other.dataUsed == this.dataUsed &&
          other.targetComparison == this.targetComparison &&
          other.priority == this.priority &&
          other.estimatedDurationMinutes == this.estimatedDurationMinutes &&
          other.status == this.status &&
          other.alternativesJson == this.alternativesJson &&
          other.evaluationOutcome == this.evaluationOutcome &&
          other.createdAt == this.createdAt);
}

class RecommendationLogsCompanion extends UpdateCompanion<RecommendationLog> {
  final Value<int> id;
  final Value<String> dateKey;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> reason;
  final Value<String> dataUsed;
  final Value<String> targetComparison;
  final Value<int> priority;
  final Value<int?> estimatedDurationMinutes;
  final Value<String> status;
  final Value<String> alternativesJson;
  final Value<String?> evaluationOutcome;
  final Value<DateTime> createdAt;
  const RecommendationLogsCompanion({
    this.id = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.reason = const Value.absent(),
    this.dataUsed = const Value.absent(),
    this.targetComparison = const Value.absent(),
    this.priority = const Value.absent(),
    this.estimatedDurationMinutes = const Value.absent(),
    this.status = const Value.absent(),
    this.alternativesJson = const Value.absent(),
    this.evaluationOutcome = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RecommendationLogsCompanion.insert({
    this.id = const Value.absent(),
    required String dateKey,
    required String kind,
    required String title,
    required String reason,
    required String dataUsed,
    required String targetComparison,
    this.priority = const Value.absent(),
    this.estimatedDurationMinutes = const Value.absent(),
    this.status = const Value.absent(),
    this.alternativesJson = const Value.absent(),
    this.evaluationOutcome = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : dateKey = Value(dateKey),
        kind = Value(kind),
        title = Value(title),
        reason = Value(reason),
        dataUsed = Value(dataUsed),
        targetComparison = Value(targetComparison);
  static Insertable<RecommendationLog> custom({
    Expression<int>? id,
    Expression<String>? dateKey,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? reason,
    Expression<String>? dataUsed,
    Expression<String>? targetComparison,
    Expression<int>? priority,
    Expression<int>? estimatedDurationMinutes,
    Expression<String>? status,
    Expression<String>? alternativesJson,
    Expression<String>? evaluationOutcome,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dateKey != null) 'date_key': dateKey,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (reason != null) 'reason': reason,
      if (dataUsed != null) 'data_used': dataUsed,
      if (targetComparison != null) 'target_comparison': targetComparison,
      if (priority != null) 'priority': priority,
      if (estimatedDurationMinutes != null)
        'estimated_duration_minutes': estimatedDurationMinutes,
      if (status != null) 'status': status,
      if (alternativesJson != null) 'alternatives_json': alternativesJson,
      if (evaluationOutcome != null) 'evaluation_outcome': evaluationOutcome,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RecommendationLogsCompanion copyWith(
      {Value<int>? id,
      Value<String>? dateKey,
      Value<String>? kind,
      Value<String>? title,
      Value<String>? reason,
      Value<String>? dataUsed,
      Value<String>? targetComparison,
      Value<int>? priority,
      Value<int?>? estimatedDurationMinutes,
      Value<String>? status,
      Value<String>? alternativesJson,
      Value<String?>? evaluationOutcome,
      Value<DateTime>? createdAt}) {
    return RecommendationLogsCompanion(
      id: id ?? this.id,
      dateKey: dateKey ?? this.dateKey,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      reason: reason ?? this.reason,
      dataUsed: dataUsed ?? this.dataUsed,
      targetComparison: targetComparison ?? this.targetComparison,
      priority: priority ?? this.priority,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      status: status ?? this.status,
      alternativesJson: alternativesJson ?? this.alternativesJson,
      evaluationOutcome: evaluationOutcome ?? this.evaluationOutcome,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (dataUsed.present) {
      map['data_used'] = Variable<String>(dataUsed.value);
    }
    if (targetComparison.present) {
      map['target_comparison'] = Variable<String>(targetComparison.value);
    }
    if (priority.present) {
      map['priority'] = Variable<int>(priority.value);
    }
    if (estimatedDurationMinutes.present) {
      map['estimated_duration_minutes'] =
          Variable<int>(estimatedDurationMinutes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (alternativesJson.present) {
      map['alternatives_json'] = Variable<String>(alternativesJson.value);
    }
    if (evaluationOutcome.present) {
      map['evaluation_outcome'] = Variable<String>(evaluationOutcome.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationLogsCompanion(')
          ..write('id: $id, ')
          ..write('dateKey: $dateKey, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('reason: $reason, ')
          ..write('dataUsed: $dataUsed, ')
          ..write('targetComparison: $targetComparison, ')
          ..write('priority: $priority, ')
          ..write('estimatedDurationMinutes: $estimatedDurationMinutes, ')
          ..write('status: $status, ')
          ..write('alternativesJson: $alternativesJson, ')
          ..write('evaluationOutcome: $evaluationOutcome, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $InAppNotificationsTable extends InAppNotifications
    with TableInfo<$InAppNotificationsTable, InAppNotification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InAppNotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _notificationIdMeta =
      const VerificationMeta('notificationId');
  @override
  late final GeneratedColumn<int> notificationId = GeneratedColumn<int>(
      'notification_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _routineIdMeta =
      const VerificationMeta('routineId');
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
      'routine_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dateKeyMeta =
      const VerificationMeta('dateKey');
  @override
  late final GeneratedColumn<String> dateKey = GeneratedColumn<String>(
      'date_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
      'body', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduledAtMeta =
      const VerificationMeta('scheduledAt');
  @override
  late final GeneratedColumn<DateTime> scheduledAt = GeneratedColumn<DateTime>(
      'scheduled_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isCanceledMeta =
      const VerificationMeta('isCanceled');
  @override
  late final GeneratedColumn<bool> isCanceled = GeneratedColumn<bool>(
      'is_canceled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_canceled" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
      'is_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        notificationId,
        routineId,
        dateKey,
        title,
        body,
        scheduledAt,
        isCanceled,
        isRead,
        createdAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'in_app_notifications';
  @override
  VerificationContext validateIntegrity(Insertable<InAppNotification> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('notification_id')) {
      context.handle(
          _notificationIdMeta,
          notificationId.isAcceptableOrUnknown(
              data['notification_id']!, _notificationIdMeta));
    } else if (isInserting) {
      context.missing(_notificationIdMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(_routineIdMeta,
          routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta));
    }
    if (data.containsKey('date_key')) {
      context.handle(_dateKeyMeta,
          dateKey.isAcceptableOrUnknown(data['date_key']!, _dateKeyMeta));
    } else if (isInserting) {
      context.missing(_dateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
          _bodyMeta, body.isAcceptableOrUnknown(data['body']!, _bodyMeta));
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('scheduled_at')) {
      context.handle(
          _scheduledAtMeta,
          scheduledAt.isAcceptableOrUnknown(
              data['scheduled_at']!, _scheduledAtMeta));
    } else if (isInserting) {
      context.missing(_scheduledAtMeta);
    }
    if (data.containsKey('is_canceled')) {
      context.handle(
          _isCanceledMeta,
          isCanceled.isAcceptableOrUnknown(
              data['is_canceled']!, _isCanceledMeta));
    }
    if (data.containsKey('is_read')) {
      context.handle(_isReadMeta,
          isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  InAppNotification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InAppNotification(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      notificationId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}notification_id'])!,
      routineId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}routine_id']),
      dateKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}date_key'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      body: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}body'])!,
      scheduledAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}scheduled_at'])!,
      isCanceled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_canceled'])!,
      isRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_read'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $InAppNotificationsTable createAlias(String alias) {
    return $InAppNotificationsTable(attachedDatabase, alias);
  }
}

class InAppNotification extends DataClass
    implements Insertable<InAppNotification> {
  final int id;
  final int notificationId;
  final int? routineId;
  final String dateKey;
  final String title;
  final String body;
  final DateTime scheduledAt;
  final bool isCanceled;
  final bool isRead;
  final DateTime createdAt;
  const InAppNotification(
      {required this.id,
      required this.notificationId,
      this.routineId,
      required this.dateKey,
      required this.title,
      required this.body,
      required this.scheduledAt,
      required this.isCanceled,
      required this.isRead,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['notification_id'] = Variable<int>(notificationId);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    map['date_key'] = Variable<String>(dateKey);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['scheduled_at'] = Variable<DateTime>(scheduledAt);
    map['is_canceled'] = Variable<bool>(isCanceled);
    map['is_read'] = Variable<bool>(isRead);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  InAppNotificationsCompanion toCompanion(bool nullToAbsent) {
    return InAppNotificationsCompanion(
      id: Value(id),
      notificationId: Value(notificationId),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      dateKey: Value(dateKey),
      title: Value(title),
      body: Value(body),
      scheduledAt: Value(scheduledAt),
      isCanceled: Value(isCanceled),
      isRead: Value(isRead),
      createdAt: Value(createdAt),
    );
  }

  factory InAppNotification.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InAppNotification(
      id: serializer.fromJson<int>(json['id']),
      notificationId: serializer.fromJson<int>(json['notificationId']),
      routineId: serializer.fromJson<int?>(json['routineId']),
      dateKey: serializer.fromJson<String>(json['dateKey']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      scheduledAt: serializer.fromJson<DateTime>(json['scheduledAt']),
      isCanceled: serializer.fromJson<bool>(json['isCanceled']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'notificationId': serializer.toJson<int>(notificationId),
      'routineId': serializer.toJson<int?>(routineId),
      'dateKey': serializer.toJson<String>(dateKey),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'scheduledAt': serializer.toJson<DateTime>(scheduledAt),
      'isCanceled': serializer.toJson<bool>(isCanceled),
      'isRead': serializer.toJson<bool>(isRead),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  InAppNotification copyWith(
          {int? id,
          int? notificationId,
          Value<int?> routineId = const Value.absent(),
          String? dateKey,
          String? title,
          String? body,
          DateTime? scheduledAt,
          bool? isCanceled,
          bool? isRead,
          DateTime? createdAt}) =>
      InAppNotification(
        id: id ?? this.id,
        notificationId: notificationId ?? this.notificationId,
        routineId: routineId.present ? routineId.value : this.routineId,
        dateKey: dateKey ?? this.dateKey,
        title: title ?? this.title,
        body: body ?? this.body,
        scheduledAt: scheduledAt ?? this.scheduledAt,
        isCanceled: isCanceled ?? this.isCanceled,
        isRead: isRead ?? this.isRead,
        createdAt: createdAt ?? this.createdAt,
      );
  InAppNotification copyWithCompanion(InAppNotificationsCompanion data) {
    return InAppNotification(
      id: data.id.present ? data.id.value : this.id,
      notificationId: data.notificationId.present
          ? data.notificationId.value
          : this.notificationId,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      dateKey: data.dateKey.present ? data.dateKey.value : this.dateKey,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      scheduledAt:
          data.scheduledAt.present ? data.scheduledAt.value : this.scheduledAt,
      isCanceled:
          data.isCanceled.present ? data.isCanceled.value : this.isCanceled,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InAppNotification(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('routineId: $routineId, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('isCanceled: $isCanceled, ')
          ..write('isRead: $isRead, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, notificationId, routineId, dateKey, title,
      body, scheduledAt, isCanceled, isRead, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InAppNotification &&
          other.id == this.id &&
          other.notificationId == this.notificationId &&
          other.routineId == this.routineId &&
          other.dateKey == this.dateKey &&
          other.title == this.title &&
          other.body == this.body &&
          other.scheduledAt == this.scheduledAt &&
          other.isCanceled == this.isCanceled &&
          other.isRead == this.isRead &&
          other.createdAt == this.createdAt);
}

class InAppNotificationsCompanion extends UpdateCompanion<InAppNotification> {
  final Value<int> id;
  final Value<int> notificationId;
  final Value<int?> routineId;
  final Value<String> dateKey;
  final Value<String> title;
  final Value<String> body;
  final Value<DateTime> scheduledAt;
  final Value<bool> isCanceled;
  final Value<bool> isRead;
  final Value<DateTime> createdAt;
  const InAppNotificationsCompanion({
    this.id = const Value.absent(),
    this.notificationId = const Value.absent(),
    this.routineId = const Value.absent(),
    this.dateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.scheduledAt = const Value.absent(),
    this.isCanceled = const Value.absent(),
    this.isRead = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  InAppNotificationsCompanion.insert({
    this.id = const Value.absent(),
    required int notificationId,
    this.routineId = const Value.absent(),
    required String dateKey,
    required String title,
    required String body,
    required DateTime scheduledAt,
    this.isCanceled = const Value.absent(),
    this.isRead = const Value.absent(),
    this.createdAt = const Value.absent(),
  })  : notificationId = Value(notificationId),
        dateKey = Value(dateKey),
        title = Value(title),
        body = Value(body),
        scheduledAt = Value(scheduledAt);
  static Insertable<InAppNotification> custom({
    Expression<int>? id,
    Expression<int>? notificationId,
    Expression<int>? routineId,
    Expression<String>? dateKey,
    Expression<String>? title,
    Expression<String>? body,
    Expression<DateTime>? scheduledAt,
    Expression<bool>? isCanceled,
    Expression<bool>? isRead,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (notificationId != null) 'notification_id': notificationId,
      if (routineId != null) 'routine_id': routineId,
      if (dateKey != null) 'date_key': dateKey,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (scheduledAt != null) 'scheduled_at': scheduledAt,
      if (isCanceled != null) 'is_canceled': isCanceled,
      if (isRead != null) 'is_read': isRead,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  InAppNotificationsCompanion copyWith(
      {Value<int>? id,
      Value<int>? notificationId,
      Value<int?>? routineId,
      Value<String>? dateKey,
      Value<String>? title,
      Value<String>? body,
      Value<DateTime>? scheduledAt,
      Value<bool>? isCanceled,
      Value<bool>? isRead,
      Value<DateTime>? createdAt}) {
    return InAppNotificationsCompanion(
      id: id ?? this.id,
      notificationId: notificationId ?? this.notificationId,
      routineId: routineId ?? this.routineId,
      dateKey: dateKey ?? this.dateKey,
      title: title ?? this.title,
      body: body ?? this.body,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      isCanceled: isCanceled ?? this.isCanceled,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (notificationId.present) {
      map['notification_id'] = Variable<int>(notificationId.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (dateKey.present) {
      map['date_key'] = Variable<String>(dateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (scheduledAt.present) {
      map['scheduled_at'] = Variable<DateTime>(scheduledAt.value);
    }
    if (isCanceled.present) {
      map['is_canceled'] = Variable<bool>(isCanceled.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InAppNotificationsCompanion(')
          ..write('id: $id, ')
          ..write('notificationId: $notificationId, ')
          ..write('routineId: $routineId, ')
          ..write('dateKey: $dateKey, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('scheduledAt: $scheduledAt, ')
          ..write('isCanceled: $isCanceled, ')
          ..write('isRead: $isRead, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ConsentRecordsTable extends ConsentRecords
    with TableInfo<$ConsentRecordsTable, ConsentRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConsentRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _consentTypeMeta =
      const VerificationMeta('consentType');
  @override
  late final GeneratedColumn<String> consentType = GeneratedColumn<String>(
      'consent_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _versionMeta =
      const VerificationMeta('version');
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
      'version', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _acceptedMeta =
      const VerificationMeta('accepted');
  @override
  late final GeneratedColumn<bool> accepted = GeneratedColumn<bool>(
      'accepted', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("accepted" IN (0, 1))'));
  static const VerificationMeta _acceptedAtMeta =
      const VerificationMeta('acceptedAt');
  @override
  late final GeneratedColumn<DateTime> acceptedAt = GeneratedColumn<DateTime>(
      'accepted_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, consentType, version, accepted, acceptedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'consent_records';
  @override
  VerificationContext validateIntegrity(Insertable<ConsentRecord> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('consent_type')) {
      context.handle(
          _consentTypeMeta,
          consentType.isAcceptableOrUnknown(
              data['consent_type']!, _consentTypeMeta));
    } else if (isInserting) {
      context.missing(_consentTypeMeta);
    }
    if (data.containsKey('version')) {
      context.handle(_versionMeta,
          version.isAcceptableOrUnknown(data['version']!, _versionMeta));
    } else if (isInserting) {
      context.missing(_versionMeta);
    }
    if (data.containsKey('accepted')) {
      context.handle(_acceptedMeta,
          accepted.isAcceptableOrUnknown(data['accepted']!, _acceptedMeta));
    } else if (isInserting) {
      context.missing(_acceptedMeta);
    }
    if (data.containsKey('accepted_at')) {
      context.handle(
          _acceptedAtMeta,
          acceptedAt.isAcceptableOrUnknown(
              data['accepted_at']!, _acceptedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConsentRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConsentRecord(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      consentType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}consent_type'])!,
      version: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}version'])!,
      accepted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}accepted'])!,
      acceptedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}accepted_at'])!,
    );
  }

  @override
  $ConsentRecordsTable createAlias(String alias) {
    return $ConsentRecordsTable(attachedDatabase, alias);
  }
}

class ConsentRecord extends DataClass implements Insertable<ConsentRecord> {
  final int id;
  final String consentType;
  final String version;
  final bool accepted;
  final DateTime acceptedAt;
  const ConsentRecord(
      {required this.id,
      required this.consentType,
      required this.version,
      required this.accepted,
      required this.acceptedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['consent_type'] = Variable<String>(consentType);
    map['version'] = Variable<String>(version);
    map['accepted'] = Variable<bool>(accepted);
    map['accepted_at'] = Variable<DateTime>(acceptedAt);
    return map;
  }

  ConsentRecordsCompanion toCompanion(bool nullToAbsent) {
    return ConsentRecordsCompanion(
      id: Value(id),
      consentType: Value(consentType),
      version: Value(version),
      accepted: Value(accepted),
      acceptedAt: Value(acceptedAt),
    );
  }

  factory ConsentRecord.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConsentRecord(
      id: serializer.fromJson<int>(json['id']),
      consentType: serializer.fromJson<String>(json['consentType']),
      version: serializer.fromJson<String>(json['version']),
      accepted: serializer.fromJson<bool>(json['accepted']),
      acceptedAt: serializer.fromJson<DateTime>(json['acceptedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'consentType': serializer.toJson<String>(consentType),
      'version': serializer.toJson<String>(version),
      'accepted': serializer.toJson<bool>(accepted),
      'acceptedAt': serializer.toJson<DateTime>(acceptedAt),
    };
  }

  ConsentRecord copyWith(
          {int? id,
          String? consentType,
          String? version,
          bool? accepted,
          DateTime? acceptedAt}) =>
      ConsentRecord(
        id: id ?? this.id,
        consentType: consentType ?? this.consentType,
        version: version ?? this.version,
        accepted: accepted ?? this.accepted,
        acceptedAt: acceptedAt ?? this.acceptedAt,
      );
  ConsentRecord copyWithCompanion(ConsentRecordsCompanion data) {
    return ConsentRecord(
      id: data.id.present ? data.id.value : this.id,
      consentType:
          data.consentType.present ? data.consentType.value : this.consentType,
      version: data.version.present ? data.version.value : this.version,
      accepted: data.accepted.present ? data.accepted.value : this.accepted,
      acceptedAt:
          data.acceptedAt.present ? data.acceptedAt.value : this.acceptedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRecord(')
          ..write('id: $id, ')
          ..write('consentType: $consentType, ')
          ..write('version: $version, ')
          ..write('accepted: $accepted, ')
          ..write('acceptedAt: $acceptedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, consentType, version, accepted, acceptedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConsentRecord &&
          other.id == this.id &&
          other.consentType == this.consentType &&
          other.version == this.version &&
          other.accepted == this.accepted &&
          other.acceptedAt == this.acceptedAt);
}

class ConsentRecordsCompanion extends UpdateCompanion<ConsentRecord> {
  final Value<int> id;
  final Value<String> consentType;
  final Value<String> version;
  final Value<bool> accepted;
  final Value<DateTime> acceptedAt;
  const ConsentRecordsCompanion({
    this.id = const Value.absent(),
    this.consentType = const Value.absent(),
    this.version = const Value.absent(),
    this.accepted = const Value.absent(),
    this.acceptedAt = const Value.absent(),
  });
  ConsentRecordsCompanion.insert({
    this.id = const Value.absent(),
    required String consentType,
    required String version,
    required bool accepted,
    this.acceptedAt = const Value.absent(),
  })  : consentType = Value(consentType),
        version = Value(version),
        accepted = Value(accepted);
  static Insertable<ConsentRecord> custom({
    Expression<int>? id,
    Expression<String>? consentType,
    Expression<String>? version,
    Expression<bool>? accepted,
    Expression<DateTime>? acceptedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (consentType != null) 'consent_type': consentType,
      if (version != null) 'version': version,
      if (accepted != null) 'accepted': accepted,
      if (acceptedAt != null) 'accepted_at': acceptedAt,
    });
  }

  ConsentRecordsCompanion copyWith(
      {Value<int>? id,
      Value<String>? consentType,
      Value<String>? version,
      Value<bool>? accepted,
      Value<DateTime>? acceptedAt}) {
    return ConsentRecordsCompanion(
      id: id ?? this.id,
      consentType: consentType ?? this.consentType,
      version: version ?? this.version,
      accepted: accepted ?? this.accepted,
      acceptedAt: acceptedAt ?? this.acceptedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (consentType.present) {
      map['consent_type'] = Variable<String>(consentType.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (accepted.present) {
      map['accepted'] = Variable<bool>(accepted.value);
    }
    if (acceptedAt.present) {
      map['accepted_at'] = Variable<DateTime>(acceptedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConsentRecordsCompanion(')
          ..write('id: $id, ')
          ..write('consentType: $consentType, ')
          ..write('version: $version, ')
          ..write('accepted: $accepted, ')
          ..write('acceptedAt: $acceptedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $NutritionTargetsTable nutritionTargets =
      $NutritionTargetsTable(this);
  late final $FoodItemsTable foodItems = $FoodItemsTable(this);
  late final $FoodPortionsTable foodPortions = $FoodPortionsTable(this);
  late final $FoodRecipesTable foodRecipes = $FoodRecipesTable(this);
  late final $FoodRecipeIngredientsTable foodRecipeIngredients =
      $FoodRecipeIngredientsTable(this);
  late final $FoodDiaryEntriesTable foodDiaryEntries =
      $FoodDiaryEntriesTable(this);
  late final $MealPlanEntriesTable mealPlanEntries =
      $MealPlanEntriesTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $WorkoutSessionsTable workoutSessions =
      $WorkoutSessionsTable(this);
  late final $WorkoutSetsTable workoutSets = $WorkoutSetsTable(this);
  late final $DailyRoutinesTable dailyRoutines = $DailyRoutinesTable(this);
  late final $RoutineActionLogsTable routineActionLogs =
      $RoutineActionLogsTable(this);
  late final $RoutineTemplatesTable routineTemplates =
      $RoutineTemplatesTable(this);
  late final $HydrationLogsTable hydrationLogs = $HydrationLogsTable(this);
  late final $SleepLogsTable sleepLogs = $SleepLogsTable(this);
  late final $BodyMeasurementsTable bodyMeasurements =
      $BodyMeasurementsTable(this);
  late final $RecommendationLogsTable recommendationLogs =
      $RecommendationLogsTable(this);
  late final $InAppNotificationsTable inAppNotifications =
      $InAppNotificationsTable(this);
  late final $ConsentRecordsTable consentRecords = $ConsentRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        userProfiles,
        nutritionTargets,
        foodItems,
        foodPortions,
        foodRecipes,
        foodRecipeIngredients,
        foodDiaryEntries,
        mealPlanEntries,
        exercises,
        workoutSessions,
        workoutSets,
        dailyRoutines,
        routineActionLogs,
        routineTemplates,
        hydrationLogs,
        sleepLogs,
        bodyMeasurements,
        recommendationLogs,
        inAppNotifications,
        consentRecords
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('food_portions', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_recipes',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('food_recipe_ingredients', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('food_recipe_ingredients', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('food_diary_entries', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_recipes',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('food_diary_entries', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('food_items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('meal_plan_entries', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('workout_sessions',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_sets', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('exercises',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('workout_sets', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$UserProfilesTableCreateCompanionBuilder = UserProfilesCompanion
    Function({
  Value<int> id,
  Value<String> name,
  required int age,
  required String biologicalSex,
  required String activityLevel,
  Value<String?> bodyConditionChoice,
  required String goalType,
  Value<int?> weightKgX10,
  Value<int?> heightCmX10,
  Value<bool> calorieHiddenMode,
  Value<String> allergiesJson,
  Value<String> medicalFlagsJson,
  Value<bool> safetyRestricted,
  Value<String> preferredWorkoutMode,
  Value<String> workdayMode,
  Value<DateTime> updatedAt,
});
typedef $$UserProfilesTableUpdateCompanionBuilder = UserProfilesCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<int> age,
  Value<String> biologicalSex,
  Value<String> activityLevel,
  Value<String?> bodyConditionChoice,
  Value<String> goalType,
  Value<int?> weightKgX10,
  Value<int?> heightCmX10,
  Value<bool> calorieHiddenMode,
  Value<String> allergiesJson,
  Value<String> medicalFlagsJson,
  Value<bool> safetyRestricted,
  Value<String> preferredWorkoutMode,
  Value<String> workdayMode,
  Value<DateTime> updatedAt,
});

final class $$UserProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile> {
  $$UserProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$NutritionTargetsTable, List<NutritionTarget>>
      _nutritionTargetsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.nutritionTargets,
              aliasName: $_aliasNameGenerator(
                  db.userProfiles.id, db.nutritionTargets.profileId));

  $$NutritionTargetsTableProcessedTableManager get nutritionTargetsRefs {
    final manager =
        $$NutritionTargetsTableTableManager($_db, $_db.nutritionTargets)
            .filter((f) => f.profileId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_nutritionTargetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get activityLevel => $composableBuilder(
      column: $table.activityLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bodyConditionChoice => $composableBuilder(
      column: $table.bodyConditionChoice,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goalType => $composableBuilder(
      column: $table.goalType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get calorieHiddenMode => $composableBuilder(
      column: $table.calorieHiddenMode,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get allergiesJson => $composableBuilder(
      column: $table.allergiesJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get medicalFlagsJson => $composableBuilder(
      column: $table.medicalFlagsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get safetyRestricted => $composableBuilder(
      column: $table.safetyRestricted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get preferredWorkoutMode => $composableBuilder(
      column: $table.preferredWorkoutMode,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> nutritionTargetsRefs(
      Expression<bool> Function($$NutritionTargetsTableFilterComposer f) f) {
    final $$NutritionTargetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.nutritionTargets,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionTargetsTableFilterComposer(
              $db: $db,
              $table: $db.nutritionTargets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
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
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get age => $composableBuilder(
      column: $table.age, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get activityLevel => $composableBuilder(
      column: $table.activityLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bodyConditionChoice => $composableBuilder(
      column: $table.bodyConditionChoice,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goalType => $composableBuilder(
      column: $table.goalType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get calorieHiddenMode => $composableBuilder(
      column: $table.calorieHiddenMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get allergiesJson => $composableBuilder(
      column: $table.allergiesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get medicalFlagsJson => $composableBuilder(
      column: $table.medicalFlagsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get safetyRestricted => $composableBuilder(
      column: $table.safetyRestricted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get preferredWorkoutMode => $composableBuilder(
      column: $table.preferredWorkoutMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get biologicalSex => $composableBuilder(
      column: $table.biologicalSex, builder: (column) => column);

  GeneratedColumn<String> get activityLevel => $composableBuilder(
      column: $table.activityLevel, builder: (column) => column);

  GeneratedColumn<String> get bodyConditionChoice => $composableBuilder(
      column: $table.bodyConditionChoice, builder: (column) => column);

  GeneratedColumn<String> get goalType =>
      $composableBuilder(column: $table.goalType, builder: (column) => column);

  GeneratedColumn<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => column);

  GeneratedColumn<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => column);

  GeneratedColumn<bool> get calorieHiddenMode => $composableBuilder(
      column: $table.calorieHiddenMode, builder: (column) => column);

  GeneratedColumn<String> get allergiesJson => $composableBuilder(
      column: $table.allergiesJson, builder: (column) => column);

  GeneratedColumn<String> get medicalFlagsJson => $composableBuilder(
      column: $table.medicalFlagsJson, builder: (column) => column);

  GeneratedColumn<bool> get safetyRestricted => $composableBuilder(
      column: $table.safetyRestricted, builder: (column) => column);

  GeneratedColumn<String> get preferredWorkoutMode => $composableBuilder(
      column: $table.preferredWorkoutMode, builder: (column) => column);

  GeneratedColumn<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> nutritionTargetsRefs<T extends Object>(
      Expression<T> Function($$NutritionTargetsTableAnnotationComposer a) f) {
    final $$NutritionTargetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.nutritionTargets,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$NutritionTargetsTableAnnotationComposer(
              $db: $db,
              $table: $db.nutritionTargets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UserProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserProfilesTable,
    UserProfile,
    $$UserProfilesTableFilterComposer,
    $$UserProfilesTableOrderingComposer,
    $$UserProfilesTableAnnotationComposer,
    $$UserProfilesTableCreateCompanionBuilder,
    $$UserProfilesTableUpdateCompanionBuilder,
    (UserProfile, $$UserProfilesTableReferences),
    UserProfile,
    PrefetchHooks Function({bool nutritionTargetsRefs})> {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> age = const Value.absent(),
            Value<String> biologicalSex = const Value.absent(),
            Value<String> activityLevel = const Value.absent(),
            Value<String?> bodyConditionChoice = const Value.absent(),
            Value<String> goalType = const Value.absent(),
            Value<int?> weightKgX10 = const Value.absent(),
            Value<int?> heightCmX10 = const Value.absent(),
            Value<bool> calorieHiddenMode = const Value.absent(),
            Value<String> allergiesJson = const Value.absent(),
            Value<String> medicalFlagsJson = const Value.absent(),
            Value<bool> safetyRestricted = const Value.absent(),
            Value<String> preferredWorkoutMode = const Value.absent(),
            Value<String> workdayMode = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              UserProfilesCompanion(
            id: id,
            name: name,
            age: age,
            biologicalSex: biologicalSex,
            activityLevel: activityLevel,
            bodyConditionChoice: bodyConditionChoice,
            goalType: goalType,
            weightKgX10: weightKgX10,
            heightCmX10: heightCmX10,
            calorieHiddenMode: calorieHiddenMode,
            allergiesJson: allergiesJson,
            medicalFlagsJson: medicalFlagsJson,
            safetyRestricted: safetyRestricted,
            preferredWorkoutMode: preferredWorkoutMode,
            workdayMode: workdayMode,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            required int age,
            required String biologicalSex,
            required String activityLevel,
            Value<String?> bodyConditionChoice = const Value.absent(),
            required String goalType,
            Value<int?> weightKgX10 = const Value.absent(),
            Value<int?> heightCmX10 = const Value.absent(),
            Value<bool> calorieHiddenMode = const Value.absent(),
            Value<String> allergiesJson = const Value.absent(),
            Value<String> medicalFlagsJson = const Value.absent(),
            Value<bool> safetyRestricted = const Value.absent(),
            Value<String> preferredWorkoutMode = const Value.absent(),
            Value<String> workdayMode = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              UserProfilesCompanion.insert(
            id: id,
            name: name,
            age: age,
            biologicalSex: biologicalSex,
            activityLevel: activityLevel,
            bodyConditionChoice: bodyConditionChoice,
            goalType: goalType,
            weightKgX10: weightKgX10,
            heightCmX10: heightCmX10,
            calorieHiddenMode: calorieHiddenMode,
            allergiesJson: allergiesJson,
            medicalFlagsJson: medicalFlagsJson,
            safetyRestricted: safetyRestricted,
            preferredWorkoutMode: preferredWorkoutMode,
            workdayMode: workdayMode,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$UserProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({nutritionTargetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (nutritionTargetsRefs) db.nutritionTargets
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (nutritionTargetsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$UserProfilesTableReferences
                            ._nutritionTargetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UserProfilesTableReferences(db, table, p0)
                                .nutritionTargetsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UserProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UserProfilesTable,
    UserProfile,
    $$UserProfilesTableFilterComposer,
    $$UserProfilesTableOrderingComposer,
    $$UserProfilesTableAnnotationComposer,
    $$UserProfilesTableCreateCompanionBuilder,
    $$UserProfilesTableUpdateCompanionBuilder,
    (UserProfile, $$UserProfilesTableReferences),
    UserProfile,
    PrefetchHooks Function({bool nutritionTargetsRefs})>;
typedef $$NutritionTargetsTableCreateCompanionBuilder
    = NutritionTargetsCompanion Function({
  Value<int> id,
  required int profileId,
  Value<int?> targetKcal,
  Value<int?> proteinG,
  Value<int?> carbsG,
  Value<int?> fatG,
  Value<int?> fiberG,
  required int hydrationMl,
  Value<int?> bmrKcal,
  Value<int?> tdeeKcal,
  required String formulaVersion,
  required String sourceNote,
  Value<bool> isPortionOnlyMode,
  Value<String> targetSource,
  Value<String?> effectiveDateKey,
  Value<String> scope,
  Value<bool> carbsAutoFromRemainder,
  Value<bool> fatAutoFromRemainder,
  Value<DateTime> createdAt,
});
typedef $$NutritionTargetsTableUpdateCompanionBuilder
    = NutritionTargetsCompanion Function({
  Value<int> id,
  Value<int> profileId,
  Value<int?> targetKcal,
  Value<int?> proteinG,
  Value<int?> carbsG,
  Value<int?> fatG,
  Value<int?> fiberG,
  Value<int> hydrationMl,
  Value<int?> bmrKcal,
  Value<int?> tdeeKcal,
  Value<String> formulaVersion,
  Value<String> sourceNote,
  Value<bool> isPortionOnlyMode,
  Value<String> targetSource,
  Value<String?> effectiveDateKey,
  Value<String> scope,
  Value<bool> carbsAutoFromRemainder,
  Value<bool> fatAutoFromRemainder,
  Value<DateTime> createdAt,
});

final class $$NutritionTargetsTableReferences extends BaseReferences<
    _$AppDatabase, $NutritionTargetsTable, NutritionTarget> {
  $$NutritionTargetsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $UserProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.userProfiles.createAlias($_aliasNameGenerator(
          db.nutritionTargets.profileId, db.userProfiles.id));

  $$UserProfilesTableProcessedTableManager get profileId {
    final manager = $$UserProfilesTableTableManager($_db, $_db.userProfiles)
        .filter((f) => f.id($_item.profileId));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$NutritionTargetsTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionTargetsTable> {
  $$NutritionTargetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetKcal => $composableBuilder(
      column: $table.targetKcal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get proteinG => $composableBuilder(
      column: $table.proteinG, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get carbsG => $composableBuilder(
      column: $table.carbsG, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fatG => $composableBuilder(
      column: $table.fatG, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fiberG => $composableBuilder(
      column: $table.fiberG, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get hydrationMl => $composableBuilder(
      column: $table.hydrationMl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get bmrKcal => $composableBuilder(
      column: $table.bmrKcal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tdeeKcal => $composableBuilder(
      column: $table.tdeeKcal, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get formulaVersion => $composableBuilder(
      column: $table.formulaVersion,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceNote => $composableBuilder(
      column: $table.sourceNote, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isPortionOnlyMode => $composableBuilder(
      column: $table.isPortionOnlyMode,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetSource => $composableBuilder(
      column: $table.targetSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scope => $composableBuilder(
      column: $table.scope, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get carbsAutoFromRemainder => $composableBuilder(
      column: $table.carbsAutoFromRemainder,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fatAutoFromRemainder => $composableBuilder(
      column: $table.fatAutoFromRemainder,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$UserProfilesTableFilterComposer get profileId {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableFilterComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionTargetsTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionTargetsTable> {
  $$NutritionTargetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetKcal => $composableBuilder(
      column: $table.targetKcal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get proteinG => $composableBuilder(
      column: $table.proteinG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get carbsG => $composableBuilder(
      column: $table.carbsG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fatG => $composableBuilder(
      column: $table.fatG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fiberG => $composableBuilder(
      column: $table.fiberG, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get hydrationMl => $composableBuilder(
      column: $table.hydrationMl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get bmrKcal => $composableBuilder(
      column: $table.bmrKcal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tdeeKcal => $composableBuilder(
      column: $table.tdeeKcal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get formulaVersion => $composableBuilder(
      column: $table.formulaVersion,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceNote => $composableBuilder(
      column: $table.sourceNote, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isPortionOnlyMode => $composableBuilder(
      column: $table.isPortionOnlyMode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetSource => $composableBuilder(
      column: $table.targetSource,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scope => $composableBuilder(
      column: $table.scope, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get carbsAutoFromRemainder => $composableBuilder(
      column: $table.carbsAutoFromRemainder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fatAutoFromRemainder => $composableBuilder(
      column: $table.fatAutoFromRemainder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$UserProfilesTableOrderingComposer get profileId {
    final $$UserProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionTargetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionTargetsTable> {
  $$NutritionTargetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get targetKcal => $composableBuilder(
      column: $table.targetKcal, builder: (column) => column);

  GeneratedColumn<int> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<int> get carbsG =>
      $composableBuilder(column: $table.carbsG, builder: (column) => column);

  GeneratedColumn<int> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<int> get fiberG =>
      $composableBuilder(column: $table.fiberG, builder: (column) => column);

  GeneratedColumn<int> get hydrationMl => $composableBuilder(
      column: $table.hydrationMl, builder: (column) => column);

  GeneratedColumn<int> get bmrKcal =>
      $composableBuilder(column: $table.bmrKcal, builder: (column) => column);

  GeneratedColumn<int> get tdeeKcal =>
      $composableBuilder(column: $table.tdeeKcal, builder: (column) => column);

  GeneratedColumn<String> get formulaVersion => $composableBuilder(
      column: $table.formulaVersion, builder: (column) => column);

  GeneratedColumn<String> get sourceNote => $composableBuilder(
      column: $table.sourceNote, builder: (column) => column);

  GeneratedColumn<bool> get isPortionOnlyMode => $composableBuilder(
      column: $table.isPortionOnlyMode, builder: (column) => column);

  GeneratedColumn<String> get targetSource => $composableBuilder(
      column: $table.targetSource, builder: (column) => column);

  GeneratedColumn<String> get effectiveDateKey => $composableBuilder(
      column: $table.effectiveDateKey, builder: (column) => column);

  GeneratedColumn<String> get scope =>
      $composableBuilder(column: $table.scope, builder: (column) => column);

  GeneratedColumn<bool> get carbsAutoFromRemainder => $composableBuilder(
      column: $table.carbsAutoFromRemainder, builder: (column) => column);

  GeneratedColumn<bool> get fatAutoFromRemainder => $composableBuilder(
      column: $table.fatAutoFromRemainder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$UserProfilesTableAnnotationComposer get profileId {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.userProfiles,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UserProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.userProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$NutritionTargetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NutritionTargetsTable,
    NutritionTarget,
    $$NutritionTargetsTableFilterComposer,
    $$NutritionTargetsTableOrderingComposer,
    $$NutritionTargetsTableAnnotationComposer,
    $$NutritionTargetsTableCreateCompanionBuilder,
    $$NutritionTargetsTableUpdateCompanionBuilder,
    (NutritionTarget, $$NutritionTargetsTableReferences),
    NutritionTarget,
    PrefetchHooks Function({bool profileId})> {
  $$NutritionTargetsTableTableManager(
      _$AppDatabase db, $NutritionTargetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionTargetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionTargetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionTargetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> profileId = const Value.absent(),
            Value<int?> targetKcal = const Value.absent(),
            Value<int?> proteinG = const Value.absent(),
            Value<int?> carbsG = const Value.absent(),
            Value<int?> fatG = const Value.absent(),
            Value<int?> fiberG = const Value.absent(),
            Value<int> hydrationMl = const Value.absent(),
            Value<int?> bmrKcal = const Value.absent(),
            Value<int?> tdeeKcal = const Value.absent(),
            Value<String> formulaVersion = const Value.absent(),
            Value<String> sourceNote = const Value.absent(),
            Value<bool> isPortionOnlyMode = const Value.absent(),
            Value<String> targetSource = const Value.absent(),
            Value<String?> effectiveDateKey = const Value.absent(),
            Value<String> scope = const Value.absent(),
            Value<bool> carbsAutoFromRemainder = const Value.absent(),
            Value<bool> fatAutoFromRemainder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              NutritionTargetsCompanion(
            id: id,
            profileId: profileId,
            targetKcal: targetKcal,
            proteinG: proteinG,
            carbsG: carbsG,
            fatG: fatG,
            fiberG: fiberG,
            hydrationMl: hydrationMl,
            bmrKcal: bmrKcal,
            tdeeKcal: tdeeKcal,
            formulaVersion: formulaVersion,
            sourceNote: sourceNote,
            isPortionOnlyMode: isPortionOnlyMode,
            targetSource: targetSource,
            effectiveDateKey: effectiveDateKey,
            scope: scope,
            carbsAutoFromRemainder: carbsAutoFromRemainder,
            fatAutoFromRemainder: fatAutoFromRemainder,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int profileId,
            Value<int?> targetKcal = const Value.absent(),
            Value<int?> proteinG = const Value.absent(),
            Value<int?> carbsG = const Value.absent(),
            Value<int?> fatG = const Value.absent(),
            Value<int?> fiberG = const Value.absent(),
            required int hydrationMl,
            Value<int?> bmrKcal = const Value.absent(),
            Value<int?> tdeeKcal = const Value.absent(),
            required String formulaVersion,
            required String sourceNote,
            Value<bool> isPortionOnlyMode = const Value.absent(),
            Value<String> targetSource = const Value.absent(),
            Value<String?> effectiveDateKey = const Value.absent(),
            Value<String> scope = const Value.absent(),
            Value<bool> carbsAutoFromRemainder = const Value.absent(),
            Value<bool> fatAutoFromRemainder = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              NutritionTargetsCompanion.insert(
            id: id,
            profileId: profileId,
            targetKcal: targetKcal,
            proteinG: proteinG,
            carbsG: carbsG,
            fatG: fatG,
            fiberG: fiberG,
            hydrationMl: hydrationMl,
            bmrKcal: bmrKcal,
            tdeeKcal: tdeeKcal,
            formulaVersion: formulaVersion,
            sourceNote: sourceNote,
            isPortionOnlyMode: isPortionOnlyMode,
            targetSource: targetSource,
            effectiveDateKey: effectiveDateKey,
            scope: scope,
            carbsAutoFromRemainder: carbsAutoFromRemainder,
            fatAutoFromRemainder: fatAutoFromRemainder,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$NutritionTargetsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$NutritionTargetsTableReferences._profileIdTable(db),
                    referencedColumn: $$NutritionTargetsTableReferences
                        ._profileIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$NutritionTargetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NutritionTargetsTable,
    NutritionTarget,
    $$NutritionTargetsTableFilterComposer,
    $$NutritionTargetsTableOrderingComposer,
    $$NutritionTargetsTableAnnotationComposer,
    $$NutritionTargetsTableCreateCompanionBuilder,
    $$NutritionTargetsTableUpdateCompanionBuilder,
    (NutritionTarget, $$NutritionTargetsTableReferences),
    NutritionTarget,
    PrefetchHooks Function({bool profileId})>;
typedef $$FoodItemsTableCreateCompanionBuilder = FoodItemsCompanion Function({
  Value<int> id,
  required String name,
  Value<String> altNames,
  required String category,
  Value<String> state,
  Value<int?> kcalPer100g,
  Value<int?> proteinGX10Per100g,
  Value<int?> carbsGX10Per100g,
  Value<int?> fatGX10Per100g,
  Value<int?> fiberGX10Per100g,
  Value<int?> sodiumMgPer100g,
  required String dataSource,
  required String sourceDetail,
  Value<int> completenessScore,
  Value<int?> estimatedPriceIdrPer100g,
  Value<int> prepTimeMinutes,
  Value<bool> noCook,
  Value<String> allergenTagsJson,
  Value<bool> isFavorite,
  Value<bool> isMyFood,
  Value<String> confidenceLevel,
  Value<String> notes,
  Value<DateTime> createdAt,
});
typedef $$FoodItemsTableUpdateCompanionBuilder = FoodItemsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> altNames,
  Value<String> category,
  Value<String> state,
  Value<int?> kcalPer100g,
  Value<int?> proteinGX10Per100g,
  Value<int?> carbsGX10Per100g,
  Value<int?> fatGX10Per100g,
  Value<int?> fiberGX10Per100g,
  Value<int?> sodiumMgPer100g,
  Value<String> dataSource,
  Value<String> sourceDetail,
  Value<int> completenessScore,
  Value<int?> estimatedPriceIdrPer100g,
  Value<int> prepTimeMinutes,
  Value<bool> noCook,
  Value<String> allergenTagsJson,
  Value<bool> isFavorite,
  Value<bool> isMyFood,
  Value<String> confidenceLevel,
  Value<String> notes,
  Value<DateTime> createdAt,
});

final class $$FoodItemsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItem> {
  $$FoodItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FoodPortionsTable, List<FoodPortion>>
      _foodPortionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.foodPortions,
          aliasName:
              $_aliasNameGenerator(db.foodItems.id, db.foodPortions.foodId));

  $$FoodPortionsTableProcessedTableManager get foodPortionsRefs {
    final manager = $$FoodPortionsTableTableManager($_db, $_db.foodPortions)
        .filter((f) => f.foodId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_foodPortionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FoodRecipeIngredientsTable,
      List<FoodRecipeIngredient>> _foodRecipeIngredientsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.foodRecipeIngredients,
          aliasName: $_aliasNameGenerator(
              db.foodItems.id, db.foodRecipeIngredients.foodId));

  $$FoodRecipeIngredientsTableProcessedTableManager
      get foodRecipeIngredientsRefs {
    final manager = $$FoodRecipeIngredientsTableTableManager(
            $_db, $_db.foodRecipeIngredients)
        .filter((f) => f.foodId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_foodRecipeIngredientsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FoodDiaryEntriesTable, List<FoodDiaryEntry>>
      _foodDiaryEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.foodDiaryEntries,
              aliasName: $_aliasNameGenerator(
                  db.foodItems.id, db.foodDiaryEntries.foodId));

  $$FoodDiaryEntriesTableProcessedTableManager get foodDiaryEntriesRefs {
    final manager =
        $$FoodDiaryEntriesTableTableManager($_db, $_db.foodDiaryEntries)
            .filter((f) => f.foodId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_foodDiaryEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MealPlanEntriesTable, List<MealPlanEntry>>
      _mealPlanEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.mealPlanEntries,
              aliasName: $_aliasNameGenerator(
                  db.foodItems.id, db.mealPlanEntries.foodId));

  $$MealPlanEntriesTableProcessedTableManager get mealPlanEntriesRefs {
    final manager =
        $$MealPlanEntriesTableTableManager($_db, $_db.mealPlanEntries)
            .filter((f) => f.foodId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_mealPlanEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FoodItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get altNames => $composableBuilder(
      column: $table.altNames, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get proteinGX10Per100g => $composableBuilder(
      column: $table.proteinGX10Per100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get carbsGX10Per100g => $composableBuilder(
      column: $table.carbsGX10Per100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fatGX10Per100g => $composableBuilder(
      column: $table.fatGX10Per100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fiberGX10Per100g => $composableBuilder(
      column: $table.fiberGX10Per100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sodiumMgPer100g => $composableBuilder(
      column: $table.sodiumMgPer100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sourceDetail => $composableBuilder(
      column: $table.sourceDetail, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get completenessScore => $composableBuilder(
      column: $table.completenessScore,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedPriceIdrPer100g => $composableBuilder(
      column: $table.estimatedPriceIdrPer100g,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get noCook => $composableBuilder(
      column: $table.noCook, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get allergenTagsJson => $composableBuilder(
      column: $table.allergenTagsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isMyFood => $composableBuilder(
      column: $table.isMyFood, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> foodPortionsRefs(
      Expression<bool> Function($$FoodPortionsTableFilterComposer f) f) {
    final $$FoodPortionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodPortions,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodPortionsTableFilterComposer(
              $db: $db,
              $table: $db.foodPortions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> foodRecipeIngredientsRefs(
      Expression<bool> Function($$FoodRecipeIngredientsTableFilterComposer f)
          f) {
    final $$FoodRecipeIngredientsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.foodRecipeIngredients,
            getReferencedColumn: (t) => t.foodId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FoodRecipeIngredientsTableFilterComposer(
                  $db: $db,
                  $table: $db.foodRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> foodDiaryEntriesRefs(
      Expression<bool> Function($$FoodDiaryEntriesTableFilterComposer f) f) {
    final $$FoodDiaryEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodDiaryEntries,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodDiaryEntriesTableFilterComposer(
              $db: $db,
              $table: $db.foodDiaryEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> mealPlanEntriesRefs(
      Expression<bool> Function($$MealPlanEntriesTableFilterComposer f) f) {
    final $$MealPlanEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.mealPlanEntries,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MealPlanEntriesTableFilterComposer(
              $db: $db,
              $table: $db.mealPlanEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get altNames => $composableBuilder(
      column: $table.altNames, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get proteinGX10Per100g => $composableBuilder(
      column: $table.proteinGX10Per100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get carbsGX10Per100g => $composableBuilder(
      column: $table.carbsGX10Per100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fatGX10Per100g => $composableBuilder(
      column: $table.fatGX10Per100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fiberGX10Per100g => $composableBuilder(
      column: $table.fiberGX10Per100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sodiumMgPer100g => $composableBuilder(
      column: $table.sodiumMgPer100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceDetail => $composableBuilder(
      column: $table.sourceDetail,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get completenessScore => $composableBuilder(
      column: $table.completenessScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedPriceIdrPer100g => $composableBuilder(
      column: $table.estimatedPriceIdrPer100g,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get noCook => $composableBuilder(
      column: $table.noCook, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get allergenTagsJson => $composableBuilder(
      column: $table.allergenTagsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isMyFood => $composableBuilder(
      column: $table.isMyFood, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FoodItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get altNames =>
      $composableBuilder(column: $table.altNames, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get kcalPer100g => $composableBuilder(
      column: $table.kcalPer100g, builder: (column) => column);

  GeneratedColumn<int> get proteinGX10Per100g => $composableBuilder(
      column: $table.proteinGX10Per100g, builder: (column) => column);

  GeneratedColumn<int> get carbsGX10Per100g => $composableBuilder(
      column: $table.carbsGX10Per100g, builder: (column) => column);

  GeneratedColumn<int> get fatGX10Per100g => $composableBuilder(
      column: $table.fatGX10Per100g, builder: (column) => column);

  GeneratedColumn<int> get fiberGX10Per100g => $composableBuilder(
      column: $table.fiberGX10Per100g, builder: (column) => column);

  GeneratedColumn<int> get sodiumMgPer100g => $composableBuilder(
      column: $table.sodiumMgPer100g, builder: (column) => column);

  GeneratedColumn<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => column);

  GeneratedColumn<String> get sourceDetail => $composableBuilder(
      column: $table.sourceDetail, builder: (column) => column);

  GeneratedColumn<int> get completenessScore => $composableBuilder(
      column: $table.completenessScore, builder: (column) => column);

  GeneratedColumn<int> get estimatedPriceIdrPer100g => $composableBuilder(
      column: $table.estimatedPriceIdrPer100g, builder: (column) => column);

  GeneratedColumn<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes, builder: (column) => column);

  GeneratedColumn<bool> get noCook =>
      $composableBuilder(column: $table.noCook, builder: (column) => column);

  GeneratedColumn<String> get allergenTagsJson => $composableBuilder(
      column: $table.allergenTagsJson, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);

  GeneratedColumn<bool> get isMyFood =>
      $composableBuilder(column: $table.isMyFood, builder: (column) => column);

  GeneratedColumn<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> foodPortionsRefs<T extends Object>(
      Expression<T> Function($$FoodPortionsTableAnnotationComposer a) f) {
    final $$FoodPortionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodPortions,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodPortionsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodPortions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> foodRecipeIngredientsRefs<T extends Object>(
      Expression<T> Function($$FoodRecipeIngredientsTableAnnotationComposer a)
          f) {
    final $$FoodRecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.foodRecipeIngredients,
            getReferencedColumn: (t) => t.foodId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FoodRecipeIngredientsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.foodRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> foodDiaryEntriesRefs<T extends Object>(
      Expression<T> Function($$FoodDiaryEntriesTableAnnotationComposer a) f) {
    final $$FoodDiaryEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodDiaryEntries,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodDiaryEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.foodDiaryEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> mealPlanEntriesRefs<T extends Object>(
      Expression<T> Function($$MealPlanEntriesTableAnnotationComposer a) f) {
    final $$MealPlanEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.mealPlanEntries,
        getReferencedColumn: (t) => t.foodId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MealPlanEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.mealPlanEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodItemsTable,
    FoodItem,
    $$FoodItemsTableFilterComposer,
    $$FoodItemsTableOrderingComposer,
    $$FoodItemsTableAnnotationComposer,
    $$FoodItemsTableCreateCompanionBuilder,
    $$FoodItemsTableUpdateCompanionBuilder,
    (FoodItem, $$FoodItemsTableReferences),
    FoodItem,
    PrefetchHooks Function(
        {bool foodPortionsRefs,
        bool foodRecipeIngredientsRefs,
        bool foodDiaryEntriesRefs,
        bool mealPlanEntriesRefs})> {
  $$FoodItemsTableTableManager(_$AppDatabase db, $FoodItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> altNames = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<int?> kcalPer100g = const Value.absent(),
            Value<int?> proteinGX10Per100g = const Value.absent(),
            Value<int?> carbsGX10Per100g = const Value.absent(),
            Value<int?> fatGX10Per100g = const Value.absent(),
            Value<int?> fiberGX10Per100g = const Value.absent(),
            Value<int?> sodiumMgPer100g = const Value.absent(),
            Value<String> dataSource = const Value.absent(),
            Value<String> sourceDetail = const Value.absent(),
            Value<int> completenessScore = const Value.absent(),
            Value<int?> estimatedPriceIdrPer100g = const Value.absent(),
            Value<int> prepTimeMinutes = const Value.absent(),
            Value<bool> noCook = const Value.absent(),
            Value<String> allergenTagsJson = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<bool> isMyFood = const Value.absent(),
            Value<String> confidenceLevel = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FoodItemsCompanion(
            id: id,
            name: name,
            altNames: altNames,
            category: category,
            state: state,
            kcalPer100g: kcalPer100g,
            proteinGX10Per100g: proteinGX10Per100g,
            carbsGX10Per100g: carbsGX10Per100g,
            fatGX10Per100g: fatGX10Per100g,
            fiberGX10Per100g: fiberGX10Per100g,
            sodiumMgPer100g: sodiumMgPer100g,
            dataSource: dataSource,
            sourceDetail: sourceDetail,
            completenessScore: completenessScore,
            estimatedPriceIdrPer100g: estimatedPriceIdrPer100g,
            prepTimeMinutes: prepTimeMinutes,
            noCook: noCook,
            allergenTagsJson: allergenTagsJson,
            isFavorite: isFavorite,
            isMyFood: isMyFood,
            confidenceLevel: confidenceLevel,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<String> altNames = const Value.absent(),
            required String category,
            Value<String> state = const Value.absent(),
            Value<int?> kcalPer100g = const Value.absent(),
            Value<int?> proteinGX10Per100g = const Value.absent(),
            Value<int?> carbsGX10Per100g = const Value.absent(),
            Value<int?> fatGX10Per100g = const Value.absent(),
            Value<int?> fiberGX10Per100g = const Value.absent(),
            Value<int?> sodiumMgPer100g = const Value.absent(),
            required String dataSource,
            required String sourceDetail,
            Value<int> completenessScore = const Value.absent(),
            Value<int?> estimatedPriceIdrPer100g = const Value.absent(),
            Value<int> prepTimeMinutes = const Value.absent(),
            Value<bool> noCook = const Value.absent(),
            Value<String> allergenTagsJson = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
            Value<bool> isMyFood = const Value.absent(),
            Value<String> confidenceLevel = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FoodItemsCompanion.insert(
            id: id,
            name: name,
            altNames: altNames,
            category: category,
            state: state,
            kcalPer100g: kcalPer100g,
            proteinGX10Per100g: proteinGX10Per100g,
            carbsGX10Per100g: carbsGX10Per100g,
            fatGX10Per100g: fatGX10Per100g,
            fiberGX10Per100g: fiberGX10Per100g,
            sodiumMgPer100g: sodiumMgPer100g,
            dataSource: dataSource,
            sourceDetail: sourceDetail,
            completenessScore: completenessScore,
            estimatedPriceIdrPer100g: estimatedPriceIdrPer100g,
            prepTimeMinutes: prepTimeMinutes,
            noCook: noCook,
            allergenTagsJson: allergenTagsJson,
            isFavorite: isFavorite,
            isMyFood: isMyFood,
            confidenceLevel: confidenceLevel,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodItemsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {foodPortionsRefs = false,
              foodRecipeIngredientsRefs = false,
              foodDiaryEntriesRefs = false,
              mealPlanEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (foodPortionsRefs) db.foodPortions,
                if (foodRecipeIngredientsRefs) db.foodRecipeIngredients,
                if (foodDiaryEntriesRefs) db.foodDiaryEntries,
                if (mealPlanEntriesRefs) db.mealPlanEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (foodPortionsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodItemsTableReferences
                            ._foodPortionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodItemsTableReferences(db, table, p0)
                                .foodPortionsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.foodId == item.id),
                        typedResults: items),
                  if (foodRecipeIngredientsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodItemsTableReferences
                            ._foodRecipeIngredientsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodItemsTableReferences(db, table, p0)
                                .foodRecipeIngredientsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.foodId == item.id),
                        typedResults: items),
                  if (foodDiaryEntriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodItemsTableReferences
                            ._foodDiaryEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodItemsTableReferences(db, table, p0)
                                .foodDiaryEntriesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.foodId == item.id),
                        typedResults: items),
                  if (mealPlanEntriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodItemsTableReferences
                            ._mealPlanEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodItemsTableReferences(db, table, p0)
                                .mealPlanEntriesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.foodId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FoodItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoodItemsTable,
    FoodItem,
    $$FoodItemsTableFilterComposer,
    $$FoodItemsTableOrderingComposer,
    $$FoodItemsTableAnnotationComposer,
    $$FoodItemsTableCreateCompanionBuilder,
    $$FoodItemsTableUpdateCompanionBuilder,
    (FoodItem, $$FoodItemsTableReferences),
    FoodItem,
    PrefetchHooks Function(
        {bool foodPortionsRefs,
        bool foodRecipeIngredientsRefs,
        bool foodDiaryEntriesRefs,
        bool mealPlanEntriesRefs})>;
typedef $$FoodPortionsTableCreateCompanionBuilder = FoodPortionsCompanion
    Function({
  Value<int> id,
  required int foodId,
  required String label,
  required int grams,
  Value<int?> minGrams,
  Value<int?> maxGrams,
  Value<bool> isEstimated,
});
typedef $$FoodPortionsTableUpdateCompanionBuilder = FoodPortionsCompanion
    Function({
  Value<int> id,
  Value<int> foodId,
  Value<String> label,
  Value<int> grams,
  Value<int?> minGrams,
  Value<int?> maxGrams,
  Value<bool> isEstimated,
});

final class $$FoodPortionsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodPortionsTable, FoodPortion> {
  $$FoodPortionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodItemsTable _foodIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias(
          $_aliasNameGenerator(db.foodPortions.foodId, db.foodItems.id));

  $$FoodItemsTableProcessedTableManager get foodId {
    final manager = $$FoodItemsTableTableManager($_db, $_db.foodItems)
        .filter((f) => f.id($_item.foodId));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FoodPortionsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodPortionsTable> {
  $$FoodPortionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minGrams => $composableBuilder(
      column: $table.minGrams, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get maxGrams => $composableBuilder(
      column: $table.maxGrams, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isEstimated => $composableBuilder(
      column: $table.isEstimated, builder: (column) => ColumnFilters(column));

  $$FoodItemsTableFilterComposer get foodId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableFilterComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodPortionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodPortionsTable> {
  $$FoodPortionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minGrams => $composableBuilder(
      column: $table.minGrams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get maxGrams => $composableBuilder(
      column: $table.maxGrams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isEstimated => $composableBuilder(
      column: $table.isEstimated, builder: (column) => ColumnOrderings(column));

  $$FoodItemsTableOrderingComposer get foodId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableOrderingComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodPortionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodPortionsTable> {
  $$FoodPortionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<int> get minGrams =>
      $composableBuilder(column: $table.minGrams, builder: (column) => column);

  GeneratedColumn<int> get maxGrams =>
      $composableBuilder(column: $table.maxGrams, builder: (column) => column);

  GeneratedColumn<bool> get isEstimated => $composableBuilder(
      column: $table.isEstimated, builder: (column) => column);

  $$FoodItemsTableAnnotationComposer get foodId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodPortionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodPortionsTable,
    FoodPortion,
    $$FoodPortionsTableFilterComposer,
    $$FoodPortionsTableOrderingComposer,
    $$FoodPortionsTableAnnotationComposer,
    $$FoodPortionsTableCreateCompanionBuilder,
    $$FoodPortionsTableUpdateCompanionBuilder,
    (FoodPortion, $$FoodPortionsTableReferences),
    FoodPortion,
    PrefetchHooks Function({bool foodId})> {
  $$FoodPortionsTableTableManager(_$AppDatabase db, $FoodPortionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodPortionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodPortionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodPortionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> foodId = const Value.absent(),
            Value<String> label = const Value.absent(),
            Value<int> grams = const Value.absent(),
            Value<int?> minGrams = const Value.absent(),
            Value<int?> maxGrams = const Value.absent(),
            Value<bool> isEstimated = const Value.absent(),
          }) =>
              FoodPortionsCompanion(
            id: id,
            foodId: foodId,
            label: label,
            grams: grams,
            minGrams: minGrams,
            maxGrams: maxGrams,
            isEstimated: isEstimated,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int foodId,
            required String label,
            required int grams,
            Value<int?> minGrams = const Value.absent(),
            Value<int?> maxGrams = const Value.absent(),
            Value<bool> isEstimated = const Value.absent(),
          }) =>
              FoodPortionsCompanion.insert(
            id: id,
            foodId: foodId,
            label: label,
            grams: grams,
            minGrams: minGrams,
            maxGrams: maxGrams,
            isEstimated: isEstimated,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodPortionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (foodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.foodId,
                    referencedTable:
                        $$FoodPortionsTableReferences._foodIdTable(db),
                    referencedColumn:
                        $$FoodPortionsTableReferences._foodIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FoodPortionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoodPortionsTable,
    FoodPortion,
    $$FoodPortionsTableFilterComposer,
    $$FoodPortionsTableOrderingComposer,
    $$FoodPortionsTableAnnotationComposer,
    $$FoodPortionsTableCreateCompanionBuilder,
    $$FoodPortionsTableUpdateCompanionBuilder,
    (FoodPortion, $$FoodPortionsTableReferences),
    FoodPortion,
    PrefetchHooks Function({bool foodId})>;
typedef $$FoodRecipesTableCreateCompanionBuilder = FoodRecipesCompanion
    Function({
  Value<int> id,
  required String name,
  Value<int> servings,
  Value<String> instructions,
  Value<int> prepTimeMinutes,
  Value<DateTime> createdAt,
});
typedef $$FoodRecipesTableUpdateCompanionBuilder = FoodRecipesCompanion
    Function({
  Value<int> id,
  Value<String> name,
  Value<int> servings,
  Value<String> instructions,
  Value<int> prepTimeMinutes,
  Value<DateTime> createdAt,
});

final class $$FoodRecipesTableReferences
    extends BaseReferences<_$AppDatabase, $FoodRecipesTable, FoodRecipe> {
  $$FoodRecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FoodRecipeIngredientsTable,
      List<FoodRecipeIngredient>> _foodRecipeIngredientsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.foodRecipeIngredients,
          aliasName: $_aliasNameGenerator(
              db.foodRecipes.id, db.foodRecipeIngredients.recipeId));

  $$FoodRecipeIngredientsTableProcessedTableManager
      get foodRecipeIngredientsRefs {
    final manager = $$FoodRecipeIngredientsTableTableManager(
            $_db, $_db.foodRecipeIngredients)
        .filter((f) => f.recipeId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_foodRecipeIngredientsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FoodDiaryEntriesTable, List<FoodDiaryEntry>>
      _foodDiaryEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.foodDiaryEntries,
              aliasName: $_aliasNameGenerator(
                  db.foodRecipes.id, db.foodDiaryEntries.recipeId));

  $$FoodDiaryEntriesTableProcessedTableManager get foodDiaryEntriesRefs {
    final manager =
        $$FoodDiaryEntriesTableTableManager($_db, $_db.foodDiaryEntries)
            .filter((f) => f.recipeId.id($_item.id));

    final cache =
        $_typedResult.readTableOrNull(_foodDiaryEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$FoodRecipesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodRecipesTable> {
  $$FoodRecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get servings => $composableBuilder(
      column: $table.servings, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> foodRecipeIngredientsRefs(
      Expression<bool> Function($$FoodRecipeIngredientsTableFilterComposer f)
          f) {
    final $$FoodRecipeIngredientsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.foodRecipeIngredients,
            getReferencedColumn: (t) => t.recipeId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FoodRecipeIngredientsTableFilterComposer(
                  $db: $db,
                  $table: $db.foodRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> foodDiaryEntriesRefs(
      Expression<bool> Function($$FoodDiaryEntriesTableFilterComposer f) f) {
    final $$FoodDiaryEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodDiaryEntries,
        getReferencedColumn: (t) => t.recipeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodDiaryEntriesTableFilterComposer(
              $db: $db,
              $table: $db.foodDiaryEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodRecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodRecipesTable> {
  $$FoodRecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get servings => $composableBuilder(
      column: $table.servings, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get instructions => $composableBuilder(
      column: $table.instructions,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$FoodRecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodRecipesTable> {
  $$FoodRecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
      column: $table.instructions, builder: (column) => column);

  GeneratedColumn<int> get prepTimeMinutes => $composableBuilder(
      column: $table.prepTimeMinutes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> foodRecipeIngredientsRefs<T extends Object>(
      Expression<T> Function($$FoodRecipeIngredientsTableAnnotationComposer a)
          f) {
    final $$FoodRecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.foodRecipeIngredients,
            getReferencedColumn: (t) => t.recipeId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$FoodRecipeIngredientsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.foodRecipeIngredients,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> foodDiaryEntriesRefs<T extends Object>(
      Expression<T> Function($$FoodDiaryEntriesTableAnnotationComposer a) f) {
    final $$FoodDiaryEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.foodDiaryEntries,
        getReferencedColumn: (t) => t.recipeId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodDiaryEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.foodDiaryEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$FoodRecipesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodRecipesTable,
    FoodRecipe,
    $$FoodRecipesTableFilterComposer,
    $$FoodRecipesTableOrderingComposer,
    $$FoodRecipesTableAnnotationComposer,
    $$FoodRecipesTableCreateCompanionBuilder,
    $$FoodRecipesTableUpdateCompanionBuilder,
    (FoodRecipe, $$FoodRecipesTableReferences),
    FoodRecipe,
    PrefetchHooks Function(
        {bool foodRecipeIngredientsRefs, bool foodDiaryEntriesRefs})> {
  $$FoodRecipesTableTableManager(_$AppDatabase db, $FoodRecipesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<int> servings = const Value.absent(),
            Value<String> instructions = const Value.absent(),
            Value<int> prepTimeMinutes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FoodRecipesCompanion(
            id: id,
            name: name,
            servings: servings,
            instructions: instructions,
            prepTimeMinutes: prepTimeMinutes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            Value<int> servings = const Value.absent(),
            Value<String> instructions = const Value.absent(),
            Value<int> prepTimeMinutes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              FoodRecipesCompanion.insert(
            id: id,
            name: name,
            servings: servings,
            instructions: instructions,
            prepTimeMinutes: prepTimeMinutes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodRecipesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {foodRecipeIngredientsRefs = false,
              foodDiaryEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (foodRecipeIngredientsRefs) db.foodRecipeIngredients,
                if (foodDiaryEntriesRefs) db.foodDiaryEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (foodRecipeIngredientsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodRecipesTableReferences
                            ._foodRecipeIngredientsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodRecipesTableReferences(db, table, p0)
                                .foodRecipeIngredientsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.recipeId == item.id),
                        typedResults: items),
                  if (foodDiaryEntriesRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$FoodRecipesTableReferences
                            ._foodDiaryEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$FoodRecipesTableReferences(db, table, p0)
                                .foodDiaryEntriesRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.recipeId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$FoodRecipesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoodRecipesTable,
    FoodRecipe,
    $$FoodRecipesTableFilterComposer,
    $$FoodRecipesTableOrderingComposer,
    $$FoodRecipesTableAnnotationComposer,
    $$FoodRecipesTableCreateCompanionBuilder,
    $$FoodRecipesTableUpdateCompanionBuilder,
    (FoodRecipe, $$FoodRecipesTableReferences),
    FoodRecipe,
    PrefetchHooks Function(
        {bool foodRecipeIngredientsRefs, bool foodDiaryEntriesRefs})>;
typedef $$FoodRecipeIngredientsTableCreateCompanionBuilder
    = FoodRecipeIngredientsCompanion Function({
  Value<int> id,
  required int recipeId,
  required int foodId,
  required int grams,
});
typedef $$FoodRecipeIngredientsTableUpdateCompanionBuilder
    = FoodRecipeIngredientsCompanion Function({
  Value<int> id,
  Value<int> recipeId,
  Value<int> foodId,
  Value<int> grams,
});

final class $$FoodRecipeIngredientsTableReferences extends BaseReferences<
    _$AppDatabase, $FoodRecipeIngredientsTable, FoodRecipeIngredient> {
  $$FoodRecipeIngredientsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $FoodRecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.foodRecipes.createAlias($_aliasNameGenerator(
          db.foodRecipeIngredients.recipeId, db.foodRecipes.id));

  $$FoodRecipesTableProcessedTableManager get recipeId {
    final manager = $$FoodRecipesTableTableManager($_db, $_db.foodRecipes)
        .filter((f) => f.id($_item.recipeId));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FoodItemsTable _foodIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias($_aliasNameGenerator(
          db.foodRecipeIngredients.foodId, db.foodItems.id));

  $$FoodItemsTableProcessedTableManager get foodId {
    final manager = $$FoodItemsTableTableManager($_db, $_db.foodItems)
        .filter((f) => f.id($_item.foodId));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FoodRecipeIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodRecipeIngredientsTable> {
  $$FoodRecipeIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnFilters(column));

  $$FoodRecipesTableFilterComposer get recipeId {
    final $$FoodRecipesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableFilterComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodItemsTableFilterComposer get foodId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableFilterComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodRecipeIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodRecipeIngredientsTable> {
  $$FoodRecipeIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnOrderings(column));

  $$FoodRecipesTableOrderingComposer get recipeId {
    final $$FoodRecipesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableOrderingComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodItemsTableOrderingComposer get foodId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableOrderingComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodRecipeIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodRecipeIngredientsTable> {
  $$FoodRecipeIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  $$FoodRecipesTableAnnotationComposer get recipeId {
    final $$FoodRecipesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableAnnotationComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodItemsTableAnnotationComposer get foodId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodRecipeIngredientsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodRecipeIngredientsTable,
    FoodRecipeIngredient,
    $$FoodRecipeIngredientsTableFilterComposer,
    $$FoodRecipeIngredientsTableOrderingComposer,
    $$FoodRecipeIngredientsTableAnnotationComposer,
    $$FoodRecipeIngredientsTableCreateCompanionBuilder,
    $$FoodRecipeIngredientsTableUpdateCompanionBuilder,
    (FoodRecipeIngredient, $$FoodRecipeIngredientsTableReferences),
    FoodRecipeIngredient,
    PrefetchHooks Function({bool recipeId, bool foodId})> {
  $$FoodRecipeIngredientsTableTableManager(
      _$AppDatabase db, $FoodRecipeIngredientsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodRecipeIngredientsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodRecipeIngredientsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodRecipeIngredientsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> recipeId = const Value.absent(),
            Value<int> foodId = const Value.absent(),
            Value<int> grams = const Value.absent(),
          }) =>
              FoodRecipeIngredientsCompanion(
            id: id,
            recipeId: recipeId,
            foodId: foodId,
            grams: grams,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int recipeId,
            required int foodId,
            required int grams,
          }) =>
              FoodRecipeIngredientsCompanion.insert(
            id: id,
            recipeId: recipeId,
            foodId: foodId,
            grams: grams,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodRecipeIngredientsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({recipeId = false, foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (recipeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recipeId,
                    referencedTable: $$FoodRecipeIngredientsTableReferences
                        ._recipeIdTable(db),
                    referencedColumn: $$FoodRecipeIngredientsTableReferences
                        ._recipeIdTable(db)
                        .id,
                  ) as T;
                }
                if (foodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.foodId,
                    referencedTable:
                        $$FoodRecipeIngredientsTableReferences._foodIdTable(db),
                    referencedColumn: $$FoodRecipeIngredientsTableReferences
                        ._foodIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FoodRecipeIngredientsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $FoodRecipeIngredientsTable,
        FoodRecipeIngredient,
        $$FoodRecipeIngredientsTableFilterComposer,
        $$FoodRecipeIngredientsTableOrderingComposer,
        $$FoodRecipeIngredientsTableAnnotationComposer,
        $$FoodRecipeIngredientsTableCreateCompanionBuilder,
        $$FoodRecipeIngredientsTableUpdateCompanionBuilder,
        (FoodRecipeIngredient, $$FoodRecipeIngredientsTableReferences),
        FoodRecipeIngredient,
        PrefetchHooks Function({bool recipeId, bool foodId})>;
typedef $$FoodDiaryEntriesTableCreateCompanionBuilder
    = FoodDiaryEntriesCompanion Function({
  Value<int> id,
  required String dateKey,
  required String mealSlot,
  Value<int?> foodId,
  Value<int?> recipeId,
  required String foodNameSnapshot,
  required int grams,
  Value<int?> kcal,
  Value<int?> proteinGX10,
  Value<int?> carbsGX10,
  Value<int?> fatGX10,
  Value<int?> fiberGX10,
  Value<bool> hasUnknownNutrients,
  required String dataSource,
  Value<String> confidenceLevel,
  Value<int?> estimatedKcalMin,
  Value<int?> estimatedKcalMax,
  Value<String?> photoPath,
  Value<String> notes,
  Value<DateTime> loggedAt,
});
typedef $$FoodDiaryEntriesTableUpdateCompanionBuilder
    = FoodDiaryEntriesCompanion Function({
  Value<int> id,
  Value<String> dateKey,
  Value<String> mealSlot,
  Value<int?> foodId,
  Value<int?> recipeId,
  Value<String> foodNameSnapshot,
  Value<int> grams,
  Value<int?> kcal,
  Value<int?> proteinGX10,
  Value<int?> carbsGX10,
  Value<int?> fatGX10,
  Value<int?> fiberGX10,
  Value<bool> hasUnknownNutrients,
  Value<String> dataSource,
  Value<String> confidenceLevel,
  Value<int?> estimatedKcalMin,
  Value<int?> estimatedKcalMax,
  Value<String?> photoPath,
  Value<String> notes,
  Value<DateTime> loggedAt,
});

final class $$FoodDiaryEntriesTableReferences extends BaseReferences<
    _$AppDatabase, $FoodDiaryEntriesTable, FoodDiaryEntry> {
  $$FoodDiaryEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $FoodItemsTable _foodIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias(
          $_aliasNameGenerator(db.foodDiaryEntries.foodId, db.foodItems.id));

  $$FoodItemsTableProcessedTableManager? get foodId {
    if ($_item.foodId == null) return null;
    final manager = $$FoodItemsTableTableManager($_db, $_db.foodItems)
        .filter((f) => f.id($_item.foodId!));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $FoodRecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.foodRecipes.createAlias($_aliasNameGenerator(
          db.foodDiaryEntries.recipeId, db.foodRecipes.id));

  $$FoodRecipesTableProcessedTableManager? get recipeId {
    if ($_item.recipeId == null) return null;
    final manager = $$FoodRecipesTableTableManager($_db, $_db.foodRecipes)
        .filter((f) => f.id($_item.recipeId!));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FoodDiaryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mealSlot => $composableBuilder(
      column: $table.mealSlot, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get foodNameSnapshot => $composableBuilder(
      column: $table.foodNameSnapshot,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get kcal => $composableBuilder(
      column: $table.kcal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get proteinGX10 => $composableBuilder(
      column: $table.proteinGX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get carbsGX10 => $composableBuilder(
      column: $table.carbsGX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fatGX10 => $composableBuilder(
      column: $table.fatGX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fiberGX10 => $composableBuilder(
      column: $table.fiberGX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hasUnknownNutrients => $composableBuilder(
      column: $table.hasUnknownNutrients,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedKcalMin => $composableBuilder(
      column: $table.estimatedKcalMin,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedKcalMax => $composableBuilder(
      column: $table.estimatedKcalMax,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnFilters(column));

  $$FoodItemsTableFilterComposer get foodId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableFilterComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodRecipesTableFilterComposer get recipeId {
    final $$FoodRecipesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableFilterComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodDiaryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mealSlot => $composableBuilder(
      column: $table.mealSlot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get foodNameSnapshot => $composableBuilder(
      column: $table.foodNameSnapshot,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get kcal => $composableBuilder(
      column: $table.kcal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get proteinGX10 => $composableBuilder(
      column: $table.proteinGX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get carbsGX10 => $composableBuilder(
      column: $table.carbsGX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fatGX10 => $composableBuilder(
      column: $table.fatGX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fiberGX10 => $composableBuilder(
      column: $table.fiberGX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hasUnknownNutrients => $composableBuilder(
      column: $table.hasUnknownNutrients,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedKcalMin => $composableBuilder(
      column: $table.estimatedKcalMin,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedKcalMax => $composableBuilder(
      column: $table.estimatedKcalMax,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnOrderings(column));

  $$FoodItemsTableOrderingComposer get foodId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableOrderingComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodRecipesTableOrderingComposer get recipeId {
    final $$FoodRecipesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableOrderingComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodDiaryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get mealSlot =>
      $composableBuilder(column: $table.mealSlot, builder: (column) => column);

  GeneratedColumn<String> get foodNameSnapshot => $composableBuilder(
      column: $table.foodNameSnapshot, builder: (column) => column);

  GeneratedColumn<int> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<int> get proteinGX10 => $composableBuilder(
      column: $table.proteinGX10, builder: (column) => column);

  GeneratedColumn<int> get carbsGX10 =>
      $composableBuilder(column: $table.carbsGX10, builder: (column) => column);

  GeneratedColumn<int> get fatGX10 =>
      $composableBuilder(column: $table.fatGX10, builder: (column) => column);

  GeneratedColumn<int> get fiberGX10 =>
      $composableBuilder(column: $table.fiberGX10, builder: (column) => column);

  GeneratedColumn<bool> get hasUnknownNutrients => $composableBuilder(
      column: $table.hasUnknownNutrients, builder: (column) => column);

  GeneratedColumn<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => column);

  GeneratedColumn<String> get confidenceLevel => $composableBuilder(
      column: $table.confidenceLevel, builder: (column) => column);

  GeneratedColumn<int> get estimatedKcalMin => $composableBuilder(
      column: $table.estimatedKcalMin, builder: (column) => column);

  GeneratedColumn<int> get estimatedKcalMax => $composableBuilder(
      column: $table.estimatedKcalMax, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  $$FoodItemsTableAnnotationComposer get foodId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$FoodRecipesTableAnnotationComposer get recipeId {
    final $$FoodRecipesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.recipeId,
        referencedTable: $db.foodRecipes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodRecipesTableAnnotationComposer(
              $db: $db,
              $table: $db.foodRecipes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$FoodDiaryEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $FoodDiaryEntriesTable,
    FoodDiaryEntry,
    $$FoodDiaryEntriesTableFilterComposer,
    $$FoodDiaryEntriesTableOrderingComposer,
    $$FoodDiaryEntriesTableAnnotationComposer,
    $$FoodDiaryEntriesTableCreateCompanionBuilder,
    $$FoodDiaryEntriesTableUpdateCompanionBuilder,
    (FoodDiaryEntry, $$FoodDiaryEntriesTableReferences),
    FoodDiaryEntry,
    PrefetchHooks Function({bool foodId, bool recipeId})> {
  $$FoodDiaryEntriesTableTableManager(
      _$AppDatabase db, $FoodDiaryEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodDiaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodDiaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodDiaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> mealSlot = const Value.absent(),
            Value<int?> foodId = const Value.absent(),
            Value<int?> recipeId = const Value.absent(),
            Value<String> foodNameSnapshot = const Value.absent(),
            Value<int> grams = const Value.absent(),
            Value<int?> kcal = const Value.absent(),
            Value<int?> proteinGX10 = const Value.absent(),
            Value<int?> carbsGX10 = const Value.absent(),
            Value<int?> fatGX10 = const Value.absent(),
            Value<int?> fiberGX10 = const Value.absent(),
            Value<bool> hasUnknownNutrients = const Value.absent(),
            Value<String> dataSource = const Value.absent(),
            Value<String> confidenceLevel = const Value.absent(),
            Value<int?> estimatedKcalMin = const Value.absent(),
            Value<int?> estimatedKcalMax = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> loggedAt = const Value.absent(),
          }) =>
              FoodDiaryEntriesCompanion(
            id: id,
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodId: foodId,
            recipeId: recipeId,
            foodNameSnapshot: foodNameSnapshot,
            grams: grams,
            kcal: kcal,
            proteinGX10: proteinGX10,
            carbsGX10: carbsGX10,
            fatGX10: fatGX10,
            fiberGX10: fiberGX10,
            hasUnknownNutrients: hasUnknownNutrients,
            dataSource: dataSource,
            confidenceLevel: confidenceLevel,
            estimatedKcalMin: estimatedKcalMin,
            estimatedKcalMax: estimatedKcalMax,
            photoPath: photoPath,
            notes: notes,
            loggedAt: loggedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required String mealSlot,
            Value<int?> foodId = const Value.absent(),
            Value<int?> recipeId = const Value.absent(),
            required String foodNameSnapshot,
            required int grams,
            Value<int?> kcal = const Value.absent(),
            Value<int?> proteinGX10 = const Value.absent(),
            Value<int?> carbsGX10 = const Value.absent(),
            Value<int?> fatGX10 = const Value.absent(),
            Value<int?> fiberGX10 = const Value.absent(),
            Value<bool> hasUnknownNutrients = const Value.absent(),
            required String dataSource,
            Value<String> confidenceLevel = const Value.absent(),
            Value<int?> estimatedKcalMin = const Value.absent(),
            Value<int?> estimatedKcalMax = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> loggedAt = const Value.absent(),
          }) =>
              FoodDiaryEntriesCompanion.insert(
            id: id,
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodId: foodId,
            recipeId: recipeId,
            foodNameSnapshot: foodNameSnapshot,
            grams: grams,
            kcal: kcal,
            proteinGX10: proteinGX10,
            carbsGX10: carbsGX10,
            fatGX10: fatGX10,
            fiberGX10: fiberGX10,
            hasUnknownNutrients: hasUnknownNutrients,
            dataSource: dataSource,
            confidenceLevel: confidenceLevel,
            estimatedKcalMin: estimatedKcalMin,
            estimatedKcalMax: estimatedKcalMax,
            photoPath: photoPath,
            notes: notes,
            loggedAt: loggedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$FoodDiaryEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({foodId = false, recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (foodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.foodId,
                    referencedTable:
                        $$FoodDiaryEntriesTableReferences._foodIdTable(db),
                    referencedColumn:
                        $$FoodDiaryEntriesTableReferences._foodIdTable(db).id,
                  ) as T;
                }
                if (recipeId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.recipeId,
                    referencedTable:
                        $$FoodDiaryEntriesTableReferences._recipeIdTable(db),
                    referencedColumn:
                        $$FoodDiaryEntriesTableReferences._recipeIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$FoodDiaryEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $FoodDiaryEntriesTable,
    FoodDiaryEntry,
    $$FoodDiaryEntriesTableFilterComposer,
    $$FoodDiaryEntriesTableOrderingComposer,
    $$FoodDiaryEntriesTableAnnotationComposer,
    $$FoodDiaryEntriesTableCreateCompanionBuilder,
    $$FoodDiaryEntriesTableUpdateCompanionBuilder,
    (FoodDiaryEntry, $$FoodDiaryEntriesTableReferences),
    FoodDiaryEntry,
    PrefetchHooks Function({bool foodId, bool recipeId})>;
typedef $$MealPlanEntriesTableCreateCompanionBuilder = MealPlanEntriesCompanion
    Function({
  Value<int> id,
  required String dateKey,
  required String mealSlot,
  required int foodId,
  required int grams,
  Value<int?> estimatedCostIdr,
  Value<int?> plannedKcal,
  Value<int?> plannedProteinG,
  Value<String?> replacedFromFoodName,
  Value<String> notes,
  Value<bool> isCompleted,
});
typedef $$MealPlanEntriesTableUpdateCompanionBuilder = MealPlanEntriesCompanion
    Function({
  Value<int> id,
  Value<String> dateKey,
  Value<String> mealSlot,
  Value<int> foodId,
  Value<int> grams,
  Value<int?> estimatedCostIdr,
  Value<int?> plannedKcal,
  Value<int?> plannedProteinG,
  Value<String?> replacedFromFoodName,
  Value<String> notes,
  Value<bool> isCompleted,
});

final class $$MealPlanEntriesTableReferences extends BaseReferences<
    _$AppDatabase, $MealPlanEntriesTable, MealPlanEntry> {
  $$MealPlanEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $FoodItemsTable _foodIdTable(_$AppDatabase db) =>
      db.foodItems.createAlias(
          $_aliasNameGenerator(db.mealPlanEntries.foodId, db.foodItems.id));

  $$FoodItemsTableProcessedTableManager get foodId {
    final manager = $$FoodItemsTableTableManager($_db, $_db.foodItems)
        .filter((f) => f.id($_item.foodId));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MealPlanEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mealSlot => $composableBuilder(
      column: $table.mealSlot, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedCostIdr => $composableBuilder(
      column: $table.estimatedCostIdr,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedKcal => $composableBuilder(
      column: $table.plannedKcal, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get plannedProteinG => $composableBuilder(
      column: $table.plannedProteinG,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get replacedFromFoodName => $composableBuilder(
      column: $table.replacedFromFoodName,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  $$FoodItemsTableFilterComposer get foodId {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableFilterComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MealPlanEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mealSlot => $composableBuilder(
      column: $table.mealSlot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grams => $composableBuilder(
      column: $table.grams, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedCostIdr => $composableBuilder(
      column: $table.estimatedCostIdr,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedKcal => $composableBuilder(
      column: $table.plannedKcal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get plannedProteinG => $composableBuilder(
      column: $table.plannedProteinG,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get replacedFromFoodName => $composableBuilder(
      column: $table.replacedFromFoodName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  $$FoodItemsTableOrderingComposer get foodId {
    final $$FoodItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableOrderingComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MealPlanEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get mealSlot =>
      $composableBuilder(column: $table.mealSlot, builder: (column) => column);

  GeneratedColumn<int> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<int> get estimatedCostIdr => $composableBuilder(
      column: $table.estimatedCostIdr, builder: (column) => column);

  GeneratedColumn<int> get plannedKcal => $composableBuilder(
      column: $table.plannedKcal, builder: (column) => column);

  GeneratedColumn<int> get plannedProteinG => $composableBuilder(
      column: $table.plannedProteinG, builder: (column) => column);

  GeneratedColumn<String> get replacedFromFoodName => $composableBuilder(
      column: $table.replacedFromFoodName, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  $$FoodItemsTableAnnotationComposer get foodId {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.foodId,
        referencedTable: $db.foodItems,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$FoodItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.foodItems,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MealPlanEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MealPlanEntriesTable,
    MealPlanEntry,
    $$MealPlanEntriesTableFilterComposer,
    $$MealPlanEntriesTableOrderingComposer,
    $$MealPlanEntriesTableAnnotationComposer,
    $$MealPlanEntriesTableCreateCompanionBuilder,
    $$MealPlanEntriesTableUpdateCompanionBuilder,
    (MealPlanEntry, $$MealPlanEntriesTableReferences),
    MealPlanEntry,
    PrefetchHooks Function({bool foodId})> {
  $$MealPlanEntriesTableTableManager(
      _$AppDatabase db, $MealPlanEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPlanEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPlanEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealPlanEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> mealSlot = const Value.absent(),
            Value<int> foodId = const Value.absent(),
            Value<int> grams = const Value.absent(),
            Value<int?> estimatedCostIdr = const Value.absent(),
            Value<int?> plannedKcal = const Value.absent(),
            Value<int?> plannedProteinG = const Value.absent(),
            Value<String?> replacedFromFoodName = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
          }) =>
              MealPlanEntriesCompanion(
            id: id,
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodId: foodId,
            grams: grams,
            estimatedCostIdr: estimatedCostIdr,
            plannedKcal: plannedKcal,
            plannedProteinG: plannedProteinG,
            replacedFromFoodName: replacedFromFoodName,
            notes: notes,
            isCompleted: isCompleted,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required String mealSlot,
            required int foodId,
            required int grams,
            Value<int?> estimatedCostIdr = const Value.absent(),
            Value<int?> plannedKcal = const Value.absent(),
            Value<int?> plannedProteinG = const Value.absent(),
            Value<String?> replacedFromFoodName = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
          }) =>
              MealPlanEntriesCompanion.insert(
            id: id,
            dateKey: dateKey,
            mealSlot: mealSlot,
            foodId: foodId,
            grams: grams,
            estimatedCostIdr: estimatedCostIdr,
            plannedKcal: plannedKcal,
            plannedProteinG: plannedProteinG,
            replacedFromFoodName: replacedFromFoodName,
            notes: notes,
            isCompleted: isCompleted,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MealPlanEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (foodId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.foodId,
                    referencedTable:
                        $$MealPlanEntriesTableReferences._foodIdTable(db),
                    referencedColumn:
                        $$MealPlanEntriesTableReferences._foodIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$MealPlanEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MealPlanEntriesTable,
    MealPlanEntry,
    $$MealPlanEntriesTableFilterComposer,
    $$MealPlanEntriesTableOrderingComposer,
    $$MealPlanEntriesTableAnnotationComposer,
    $$MealPlanEntriesTableCreateCompanionBuilder,
    $$MealPlanEntriesTableUpdateCompanionBuilder,
    (MealPlanEntry, $$MealPlanEntriesTableReferences),
    MealPlanEntry,
    PrefetchHooks Function({bool foodId})>;
typedef $$ExercisesTableCreateCompanionBuilder = ExercisesCompanion Function({
  Value<int> id,
  required String slug,
  required String name,
  required String muscleGroup,
  Value<String> secondaryMuscles,
  required String mode,
  required String equipment,
  Value<String> level,
  required String stepsJson,
  required String commonMistakes,
  required String safetyWarning,
  Value<String> alternativesJson,
  Value<String?> startImageAsset,
  Value<String?> endImageAsset,
  required String imageAccessibilityDesc,
  Value<bool> hasFullMedia,
  Value<bool> isFavorite,
});
typedef $$ExercisesTableUpdateCompanionBuilder = ExercisesCompanion Function({
  Value<int> id,
  Value<String> slug,
  Value<String> name,
  Value<String> muscleGroup,
  Value<String> secondaryMuscles,
  Value<String> mode,
  Value<String> equipment,
  Value<String> level,
  Value<String> stepsJson,
  Value<String> commonMistakes,
  Value<String> safetyWarning,
  Value<String> alternativesJson,
  Value<String?> startImageAsset,
  Value<String?> endImageAsset,
  Value<String> imageAccessibilityDesc,
  Value<bool> hasFullMedia,
  Value<bool> isFavorite,
});

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, Exercise> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkoutSetsTable, List<WorkoutSet>>
      _workoutSetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.workoutSets,
          aliasName:
              $_aliasNameGenerator(db.exercises.id, db.workoutSets.exerciseId));

  $$WorkoutSetsTableProcessedTableManager get workoutSetsRefs {
    final manager = $$WorkoutSetsTableTableManager($_db, $_db.workoutSets)
        .filter((f) => f.exerciseId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get muscleGroup => $composableBuilder(
      column: $table.muscleGroup, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get secondaryMuscles => $composableBuilder(
      column: $table.secondaryMuscles,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get equipment => $composableBuilder(
      column: $table.equipment, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stepsJson => $composableBuilder(
      column: $table.stepsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get commonMistakes => $composableBuilder(
      column: $table.commonMistakes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get safetyWarning => $composableBuilder(
      column: $table.safetyWarning, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startImageAsset => $composableBuilder(
      column: $table.startImageAsset,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endImageAsset => $composableBuilder(
      column: $table.endImageAsset, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get imageAccessibilityDesc => $composableBuilder(
      column: $table.imageAccessibilityDesc,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hasFullMedia => $composableBuilder(
      column: $table.hasFullMedia, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnFilters(column));

  Expression<bool> workoutSetsRefs(
      Expression<bool> Function($$WorkoutSetsTableFilterComposer f) f) {
    final $$WorkoutSetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get muscleGroup => $composableBuilder(
      column: $table.muscleGroup, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get secondaryMuscles => $composableBuilder(
      column: $table.secondaryMuscles,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode => $composableBuilder(
      column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get equipment => $composableBuilder(
      column: $table.equipment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get level => $composableBuilder(
      column: $table.level, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stepsJson => $composableBuilder(
      column: $table.stepsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get commonMistakes => $composableBuilder(
      column: $table.commonMistakes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get safetyWarning => $composableBuilder(
      column: $table.safetyWarning,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startImageAsset => $composableBuilder(
      column: $table.startImageAsset,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endImageAsset => $composableBuilder(
      column: $table.endImageAsset,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get imageAccessibilityDesc => $composableBuilder(
      column: $table.imageAccessibilityDesc,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hasFullMedia => $composableBuilder(
      column: $table.hasFullMedia,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => ColumnOrderings(column));
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get muscleGroup => $composableBuilder(
      column: $table.muscleGroup, builder: (column) => column);

  GeneratedColumn<String> get secondaryMuscles => $composableBuilder(
      column: $table.secondaryMuscles, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumn<String> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get stepsJson =>
      $composableBuilder(column: $table.stepsJson, builder: (column) => column);

  GeneratedColumn<String> get commonMistakes => $composableBuilder(
      column: $table.commonMistakes, builder: (column) => column);

  GeneratedColumn<String> get safetyWarning => $composableBuilder(
      column: $table.safetyWarning, builder: (column) => column);

  GeneratedColumn<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson, builder: (column) => column);

  GeneratedColumn<String> get startImageAsset => $composableBuilder(
      column: $table.startImageAsset, builder: (column) => column);

  GeneratedColumn<String> get endImageAsset => $composableBuilder(
      column: $table.endImageAsset, builder: (column) => column);

  GeneratedColumn<String> get imageAccessibilityDesc => $composableBuilder(
      column: $table.imageAccessibilityDesc, builder: (column) => column);

  GeneratedColumn<bool> get hasFullMedia => $composableBuilder(
      column: $table.hasFullMedia, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
      column: $table.isFavorite, builder: (column) => column);

  Expression<T> workoutSetsRefs<T extends Object>(
      Expression<T> Function($$WorkoutSetsTableAnnotationComposer a) f) {
    final $$WorkoutSetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.exerciseId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ExercisesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExercisesTable,
    Exercise,
    $$ExercisesTableFilterComposer,
    $$ExercisesTableOrderingComposer,
    $$ExercisesTableAnnotationComposer,
    $$ExercisesTableCreateCompanionBuilder,
    $$ExercisesTableUpdateCompanionBuilder,
    (Exercise, $$ExercisesTableReferences),
    Exercise,
    PrefetchHooks Function({bool workoutSetsRefs})> {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> slug = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> muscleGroup = const Value.absent(),
            Value<String> secondaryMuscles = const Value.absent(),
            Value<String> mode = const Value.absent(),
            Value<String> equipment = const Value.absent(),
            Value<String> level = const Value.absent(),
            Value<String> stepsJson = const Value.absent(),
            Value<String> commonMistakes = const Value.absent(),
            Value<String> safetyWarning = const Value.absent(),
            Value<String> alternativesJson = const Value.absent(),
            Value<String?> startImageAsset = const Value.absent(),
            Value<String?> endImageAsset = const Value.absent(),
            Value<String> imageAccessibilityDesc = const Value.absent(),
            Value<bool> hasFullMedia = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
          }) =>
              ExercisesCompanion(
            id: id,
            slug: slug,
            name: name,
            muscleGroup: muscleGroup,
            secondaryMuscles: secondaryMuscles,
            mode: mode,
            equipment: equipment,
            level: level,
            stepsJson: stepsJson,
            commonMistakes: commonMistakes,
            safetyWarning: safetyWarning,
            alternativesJson: alternativesJson,
            startImageAsset: startImageAsset,
            endImageAsset: endImageAsset,
            imageAccessibilityDesc: imageAccessibilityDesc,
            hasFullMedia: hasFullMedia,
            isFavorite: isFavorite,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String slug,
            required String name,
            required String muscleGroup,
            Value<String> secondaryMuscles = const Value.absent(),
            required String mode,
            required String equipment,
            Value<String> level = const Value.absent(),
            required String stepsJson,
            required String commonMistakes,
            required String safetyWarning,
            Value<String> alternativesJson = const Value.absent(),
            Value<String?> startImageAsset = const Value.absent(),
            Value<String?> endImageAsset = const Value.absent(),
            required String imageAccessibilityDesc,
            Value<bool> hasFullMedia = const Value.absent(),
            Value<bool> isFavorite = const Value.absent(),
          }) =>
              ExercisesCompanion.insert(
            id: id,
            slug: slug,
            name: name,
            muscleGroup: muscleGroup,
            secondaryMuscles: secondaryMuscles,
            mode: mode,
            equipment: equipment,
            level: level,
            stepsJson: stepsJson,
            commonMistakes: commonMistakes,
            safetyWarning: safetyWarning,
            alternativesJson: alternativesJson,
            startImageAsset: startImageAsset,
            endImageAsset: endImageAsset,
            imageAccessibilityDesc: imageAccessibilityDesc,
            hasFullMedia: hasFullMedia,
            isFavorite: isFavorite,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExercisesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workoutSetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (workoutSetsRefs) db.workoutSets],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutSetsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$ExercisesTableReferences
                            ._workoutSetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ExercisesTableReferences(db, table, p0)
                                .workoutSetsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.exerciseId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ExercisesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExercisesTable,
    Exercise,
    $$ExercisesTableFilterComposer,
    $$ExercisesTableOrderingComposer,
    $$ExercisesTableAnnotationComposer,
    $$ExercisesTableCreateCompanionBuilder,
    $$ExercisesTableUpdateCompanionBuilder,
    (Exercise, $$ExercisesTableReferences),
    Exercise,
    PrefetchHooks Function({bool workoutSetsRefs})>;
typedef $$WorkoutSessionsTableCreateCompanionBuilder = WorkoutSessionsCompanion
    Function({
  Value<int> id,
  required String dateKey,
  required String programType,
  Value<String> activityCategory,
  Value<String?> sportSlug,
  Value<int?> rpe,
  required String status,
  Value<int> durationMinutes,
  Value<bool> painReported,
  Value<String?> painArea,
  Value<String> notes,
  Value<DateTime> startedAt,
  Value<DateTime?> completedAt,
});
typedef $$WorkoutSessionsTableUpdateCompanionBuilder = WorkoutSessionsCompanion
    Function({
  Value<int> id,
  Value<String> dateKey,
  Value<String> programType,
  Value<String> activityCategory,
  Value<String?> sportSlug,
  Value<int?> rpe,
  Value<String> status,
  Value<int> durationMinutes,
  Value<bool> painReported,
  Value<String?> painArea,
  Value<String> notes,
  Value<DateTime> startedAt,
  Value<DateTime?> completedAt,
});

final class $$WorkoutSessionsTableReferences extends BaseReferences<
    _$AppDatabase, $WorkoutSessionsTable, WorkoutSession> {
  $$WorkoutSessionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$WorkoutSetsTable, List<WorkoutSet>>
      _workoutSetsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.workoutSets,
              aliasName: $_aliasNameGenerator(
                  db.workoutSessions.id, db.workoutSets.sessionId));

  $$WorkoutSetsTableProcessedTableManager get workoutSetsRefs {
    final manager = $$WorkoutSetsTableTableManager($_db, $_db.workoutSets)
        .filter((f) => f.sessionId.id($_item.id));

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get programType => $composableBuilder(
      column: $table.programType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get activityCategory => $composableBuilder(
      column: $table.activityCategory,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get sportSlug => $composableBuilder(
      column: $table.sportSlug, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get painReported => $composableBuilder(
      column: $table.painReported, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get painArea => $composableBuilder(
      column: $table.painArea, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> workoutSetsRefs(
      Expression<bool> Function($$WorkoutSetsTableFilterComposer f) f) {
    final $$WorkoutSetsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get programType => $composableBuilder(
      column: $table.programType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get activityCategory => $composableBuilder(
      column: $table.activityCategory,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sportSlug => $composableBuilder(
      column: $table.sportSlug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get painReported => $composableBuilder(
      column: $table.painReported,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get painArea => $composableBuilder(
      column: $table.painArea, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => ColumnOrderings(column));
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get programType => $composableBuilder(
      column: $table.programType, builder: (column) => column);

  GeneratedColumn<String> get activityCategory => $composableBuilder(
      column: $table.activityCategory, builder: (column) => column);

  GeneratedColumn<String> get sportSlug =>
      $composableBuilder(column: $table.sportSlug, builder: (column) => column);

  GeneratedColumn<int> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes, builder: (column) => column);

  GeneratedColumn<bool> get painReported => $composableBuilder(
      column: $table.painReported, builder: (column) => column);

  GeneratedColumn<String> get painArea =>
      $composableBuilder(column: $table.painArea, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
      column: $table.completedAt, builder: (column) => column);

  Expression<T> workoutSetsRefs<T extends Object>(
      Expression<T> Function($$WorkoutSetsTableAnnotationComposer a) f) {
    final $$WorkoutSetsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.workoutSets,
        getReferencedColumn: (t) => t.sessionId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSetsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSets,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$WorkoutSessionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkoutSessionsTable,
    WorkoutSession,
    $$WorkoutSessionsTableFilterComposer,
    $$WorkoutSessionsTableOrderingComposer,
    $$WorkoutSessionsTableAnnotationComposer,
    $$WorkoutSessionsTableCreateCompanionBuilder,
    $$WorkoutSessionsTableUpdateCompanionBuilder,
    (WorkoutSession, $$WorkoutSessionsTableReferences),
    WorkoutSession,
    PrefetchHooks Function({bool workoutSetsRefs})> {
  $$WorkoutSessionsTableTableManager(
      _$AppDatabase db, $WorkoutSessionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> programType = const Value.absent(),
            Value<String> activityCategory = const Value.absent(),
            Value<String?> sportSlug = const Value.absent(),
            Value<int?> rpe = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<bool> painReported = const Value.absent(),
            Value<String?> painArea = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
          }) =>
              WorkoutSessionsCompanion(
            id: id,
            dateKey: dateKey,
            programType: programType,
            activityCategory: activityCategory,
            sportSlug: sportSlug,
            rpe: rpe,
            status: status,
            durationMinutes: durationMinutes,
            painReported: painReported,
            painArea: painArea,
            notes: notes,
            startedAt: startedAt,
            completedAt: completedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required String programType,
            Value<String> activityCategory = const Value.absent(),
            Value<String?> sportSlug = const Value.absent(),
            Value<int?> rpe = const Value.absent(),
            required String status,
            Value<int> durationMinutes = const Value.absent(),
            Value<bool> painReported = const Value.absent(),
            Value<String?> painArea = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> startedAt = const Value.absent(),
            Value<DateTime?> completedAt = const Value.absent(),
          }) =>
              WorkoutSessionsCompanion.insert(
            id: id,
            dateKey: dateKey,
            programType: programType,
            activityCategory: activityCategory,
            sportSlug: sportSlug,
            rpe: rpe,
            status: status,
            durationMinutes: durationMinutes,
            painReported: painReported,
            painArea: painArea,
            notes: notes,
            startedAt: startedAt,
            completedAt: completedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkoutSessionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({workoutSetsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (workoutSetsRefs) db.workoutSets],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutSetsRefs)
                    await $_getPrefetchedData(
                        currentTable: table,
                        referencedTable: $$WorkoutSessionsTableReferences
                            ._workoutSetsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$WorkoutSessionsTableReferences(db, table, p0)
                                .workoutSetsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.sessionId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$WorkoutSessionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkoutSessionsTable,
    WorkoutSession,
    $$WorkoutSessionsTableFilterComposer,
    $$WorkoutSessionsTableOrderingComposer,
    $$WorkoutSessionsTableAnnotationComposer,
    $$WorkoutSessionsTableCreateCompanionBuilder,
    $$WorkoutSessionsTableUpdateCompanionBuilder,
    (WorkoutSession, $$WorkoutSessionsTableReferences),
    WorkoutSession,
    PrefetchHooks Function({bool workoutSetsRefs})>;
typedef $$WorkoutSetsTableCreateCompanionBuilder = WorkoutSetsCompanion
    Function({
  Value<int> id,
  required int sessionId,
  required int exerciseId,
  required int setOrder,
  required int targetReps,
  Value<int?> actualReps,
  Value<int> weightKgX10,
  Value<int?> rpe,
  Value<bool> isCompleted,
  Value<bool> goodTechnique,
  Value<bool> painFelt,
});
typedef $$WorkoutSetsTableUpdateCompanionBuilder = WorkoutSetsCompanion
    Function({
  Value<int> id,
  Value<int> sessionId,
  Value<int> exerciseId,
  Value<int> setOrder,
  Value<int> targetReps,
  Value<int?> actualReps,
  Value<int> weightKgX10,
  Value<int?> rpe,
  Value<bool> isCompleted,
  Value<bool> goodTechnique,
  Value<bool> painFelt,
});

final class $$WorkoutSetsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutSetsTable, WorkoutSet> {
  $$WorkoutSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutSessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.workoutSessions.createAlias($_aliasNameGenerator(
          db.workoutSets.sessionId, db.workoutSessions.id));

  $$WorkoutSessionsTableProcessedTableManager get sessionId {
    final manager =
        $$WorkoutSessionsTableTableManager($_db, $_db.workoutSessions)
            .filter((f) => f.id($_item.sessionId));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
          $_aliasNameGenerator(db.workoutSets.exerciseId, db.exercises.id));

  $$ExercisesTableProcessedTableManager get exerciseId {
    final manager = $$ExercisesTableTableManager($_db, $_db.exercises)
        .filter((f) => f.id($_item.exerciseId));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$WorkoutSetsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get setOrder => $composableBuilder(
      column: $table.setOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get targetReps => $composableBuilder(
      column: $table.targetReps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get actualReps => $composableBuilder(
      column: $table.actualReps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get goodTechnique => $composableBuilder(
      column: $table.goodTechnique, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get painFelt => $composableBuilder(
      column: $table.painFelt, builder: (column) => ColumnFilters(column));

  $$WorkoutSessionsTableFilterComposer get sessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableFilterComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableFilterComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get setOrder => $composableBuilder(
      column: $table.setOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get targetReps => $composableBuilder(
      column: $table.targetReps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get actualReps => $composableBuilder(
      column: $table.actualReps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get rpe => $composableBuilder(
      column: $table.rpe, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get goodTechnique => $composableBuilder(
      column: $table.goodTechnique,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get painFelt => $composableBuilder(
      column: $table.painFelt, builder: (column) => ColumnOrderings(column));

  $$WorkoutSessionsTableOrderingComposer get sessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableOrderingComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableOrderingComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get setOrder =>
      $composableBuilder(column: $table.setOrder, builder: (column) => column);

  GeneratedColumn<int> get targetReps => $composableBuilder(
      column: $table.targetReps, builder: (column) => column);

  GeneratedColumn<int> get actualReps => $composableBuilder(
      column: $table.actualReps, builder: (column) => column);

  GeneratedColumn<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => column);

  GeneratedColumn<int> get rpe =>
      $composableBuilder(column: $table.rpe, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<bool> get goodTechnique => $composableBuilder(
      column: $table.goodTechnique, builder: (column) => column);

  GeneratedColumn<bool> get painFelt =>
      $composableBuilder(column: $table.painFelt, builder: (column) => column);

  $$WorkoutSessionsTableAnnotationComposer get sessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sessionId,
        referencedTable: $db.workoutSessions,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$WorkoutSessionsTableAnnotationComposer(
              $db: $db,
              $table: $db.workoutSessions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.exerciseId,
        referencedTable: $db.exercises,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExercisesTableAnnotationComposer(
              $db: $db,
              $table: $db.exercises,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$WorkoutSetsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WorkoutSetsTable,
    WorkoutSet,
    $$WorkoutSetsTableFilterComposer,
    $$WorkoutSetsTableOrderingComposer,
    $$WorkoutSetsTableAnnotationComposer,
    $$WorkoutSetsTableCreateCompanionBuilder,
    $$WorkoutSetsTableUpdateCompanionBuilder,
    (WorkoutSet, $$WorkoutSetsTableReferences),
    WorkoutSet,
    PrefetchHooks Function({bool sessionId, bool exerciseId})> {
  $$WorkoutSetsTableTableManager(_$AppDatabase db, $WorkoutSetsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> sessionId = const Value.absent(),
            Value<int> exerciseId = const Value.absent(),
            Value<int> setOrder = const Value.absent(),
            Value<int> targetReps = const Value.absent(),
            Value<int?> actualReps = const Value.absent(),
            Value<int> weightKgX10 = const Value.absent(),
            Value<int?> rpe = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<bool> goodTechnique = const Value.absent(),
            Value<bool> painFelt = const Value.absent(),
          }) =>
              WorkoutSetsCompanion(
            id: id,
            sessionId: sessionId,
            exerciseId: exerciseId,
            setOrder: setOrder,
            targetReps: targetReps,
            actualReps: actualReps,
            weightKgX10: weightKgX10,
            rpe: rpe,
            isCompleted: isCompleted,
            goodTechnique: goodTechnique,
            painFelt: painFelt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int sessionId,
            required int exerciseId,
            required int setOrder,
            required int targetReps,
            Value<int?> actualReps = const Value.absent(),
            Value<int> weightKgX10 = const Value.absent(),
            Value<int?> rpe = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<bool> goodTechnique = const Value.absent(),
            Value<bool> painFelt = const Value.absent(),
          }) =>
              WorkoutSetsCompanion.insert(
            id: id,
            sessionId: sessionId,
            exerciseId: exerciseId,
            setOrder: setOrder,
            targetReps: targetReps,
            actualReps: actualReps,
            weightKgX10: weightKgX10,
            rpe: rpe,
            isCompleted: isCompleted,
            goodTechnique: goodTechnique,
            painFelt: painFelt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$WorkoutSetsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({sessionId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (sessionId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sessionId,
                    referencedTable:
                        $$WorkoutSetsTableReferences._sessionIdTable(db),
                    referencedColumn:
                        $$WorkoutSetsTableReferences._sessionIdTable(db).id,
                  ) as T;
                }
                if (exerciseId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.exerciseId,
                    referencedTable:
                        $$WorkoutSetsTableReferences._exerciseIdTable(db),
                    referencedColumn:
                        $$WorkoutSetsTableReferences._exerciseIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$WorkoutSetsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WorkoutSetsTable,
    WorkoutSet,
    $$WorkoutSetsTableFilterComposer,
    $$WorkoutSetsTableOrderingComposer,
    $$WorkoutSetsTableAnnotationComposer,
    $$WorkoutSetsTableCreateCompanionBuilder,
    $$WorkoutSetsTableUpdateCompanionBuilder,
    (WorkoutSet, $$WorkoutSetsTableReferences),
    WorkoutSet,
    PrefetchHooks Function({bool sessionId, bool exerciseId})>;
typedef $$DailyRoutinesTableCreateCompanionBuilder = DailyRoutinesCompanion
    Function({
  Value<int> id,
  required String dateKey,
  required String title,
  required String category,
  required String scheduledTime,
  Value<int> durationMinutes,
  Value<String> status,
  Value<String> workdayMode,
  Value<String> description,
  Value<String> purpose,
  Value<String> recordedOutcome,
  Value<String?> swappedFromTitle,
  Value<String?> swapReason,
  Value<String?> skipReason,
  Value<String?> skipNotes,
  Value<bool> isCustom,
  Value<String> notes,
});
typedef $$DailyRoutinesTableUpdateCompanionBuilder = DailyRoutinesCompanion
    Function({
  Value<int> id,
  Value<String> dateKey,
  Value<String> title,
  Value<String> category,
  Value<String> scheduledTime,
  Value<int> durationMinutes,
  Value<String> status,
  Value<String> workdayMode,
  Value<String> description,
  Value<String> purpose,
  Value<String> recordedOutcome,
  Value<String?> swappedFromTitle,
  Value<String?> swapReason,
  Value<String?> skipReason,
  Value<String?> skipNotes,
  Value<bool> isCustom,
  Value<String> notes,
});

class $$DailyRoutinesTableFilterComposer
    extends Composer<_$AppDatabase, $DailyRoutinesTable> {
  $$DailyRoutinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recordedOutcome => $composableBuilder(
      column: $table.recordedOutcome,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get swappedFromTitle => $composableBuilder(
      column: $table.swappedFromTitle,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get swapReason => $composableBuilder(
      column: $table.swapReason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get skipReason => $composableBuilder(
      column: $table.skipReason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get skipNotes => $composableBuilder(
      column: $table.skipNotes, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $$DailyRoutinesTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyRoutinesTable> {
  $$DailyRoutinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purpose => $composableBuilder(
      column: $table.purpose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recordedOutcome => $composableBuilder(
      column: $table.recordedOutcome,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get swappedFromTitle => $composableBuilder(
      column: $table.swappedFromTitle,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get swapReason => $composableBuilder(
      column: $table.swapReason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get skipReason => $composableBuilder(
      column: $table.skipReason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get skipNotes => $composableBuilder(
      column: $table.skipNotes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCustom => $composableBuilder(
      column: $table.isCustom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$DailyRoutinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyRoutinesTable> {
  $$DailyRoutinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get scheduledTime => $composableBuilder(
      column: $table.scheduledTime, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get purpose =>
      $composableBuilder(column: $table.purpose, builder: (column) => column);

  GeneratedColumn<String> get recordedOutcome => $composableBuilder(
      column: $table.recordedOutcome, builder: (column) => column);

  GeneratedColumn<String> get swappedFromTitle => $composableBuilder(
      column: $table.swappedFromTitle, builder: (column) => column);

  GeneratedColumn<String> get swapReason => $composableBuilder(
      column: $table.swapReason, builder: (column) => column);

  GeneratedColumn<String> get skipReason => $composableBuilder(
      column: $table.skipReason, builder: (column) => column);

  GeneratedColumn<String> get skipNotes =>
      $composableBuilder(column: $table.skipNotes, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$DailyRoutinesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DailyRoutinesTable,
    DailyRoutine,
    $$DailyRoutinesTableFilterComposer,
    $$DailyRoutinesTableOrderingComposer,
    $$DailyRoutinesTableAnnotationComposer,
    $$DailyRoutinesTableCreateCompanionBuilder,
    $$DailyRoutinesTableUpdateCompanionBuilder,
    (
      DailyRoutine,
      BaseReferences<_$AppDatabase, $DailyRoutinesTable, DailyRoutine>
    ),
    DailyRoutine,
    PrefetchHooks Function()> {
  $$DailyRoutinesTableTableManager(_$AppDatabase db, $DailyRoutinesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyRoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyRoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyRoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> scheduledTime = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> workdayMode = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> purpose = const Value.absent(),
            Value<String> recordedOutcome = const Value.absent(),
            Value<String?> swappedFromTitle = const Value.absent(),
            Value<String?> swapReason = const Value.absent(),
            Value<String?> skipReason = const Value.absent(),
            Value<String?> skipNotes = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<String> notes = const Value.absent(),
          }) =>
              DailyRoutinesCompanion(
            id: id,
            dateKey: dateKey,
            title: title,
            category: category,
            scheduledTime: scheduledTime,
            durationMinutes: durationMinutes,
            status: status,
            workdayMode: workdayMode,
            description: description,
            purpose: purpose,
            recordedOutcome: recordedOutcome,
            swappedFromTitle: swappedFromTitle,
            swapReason: swapReason,
            skipReason: skipReason,
            skipNotes: skipNotes,
            isCustom: isCustom,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required String title,
            required String category,
            required String scheduledTime,
            Value<int> durationMinutes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> workdayMode = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> purpose = const Value.absent(),
            Value<String> recordedOutcome = const Value.absent(),
            Value<String?> swappedFromTitle = const Value.absent(),
            Value<String?> swapReason = const Value.absent(),
            Value<String?> skipReason = const Value.absent(),
            Value<String?> skipNotes = const Value.absent(),
            Value<bool> isCustom = const Value.absent(),
            Value<String> notes = const Value.absent(),
          }) =>
              DailyRoutinesCompanion.insert(
            id: id,
            dateKey: dateKey,
            title: title,
            category: category,
            scheduledTime: scheduledTime,
            durationMinutes: durationMinutes,
            status: status,
            workdayMode: workdayMode,
            description: description,
            purpose: purpose,
            recordedOutcome: recordedOutcome,
            swappedFromTitle: swappedFromTitle,
            swapReason: swapReason,
            skipReason: skipReason,
            skipNotes: skipNotes,
            isCustom: isCustom,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$DailyRoutinesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DailyRoutinesTable,
    DailyRoutine,
    $$DailyRoutinesTableFilterComposer,
    $$DailyRoutinesTableOrderingComposer,
    $$DailyRoutinesTableAnnotationComposer,
    $$DailyRoutinesTableCreateCompanionBuilder,
    $$DailyRoutinesTableUpdateCompanionBuilder,
    (
      DailyRoutine,
      BaseReferences<_$AppDatabase, $DailyRoutinesTable, DailyRoutine>
    ),
    DailyRoutine,
    PrefetchHooks Function()>;
typedef $$RoutineActionLogsTableCreateCompanionBuilder
    = RoutineActionLogsCompanion Function({
  Value<int> id,
  required String dateKey,
  Value<int?> routineId,
  required String targetKind,
  required String actionType,
  required String fromTitle,
  Value<String?> toTitle,
  Value<String?> reason,
  Value<String?> painArea,
  Value<String?> followUp,
  Value<String> notes,
  Value<DateTime> createdAt,
});
typedef $$RoutineActionLogsTableUpdateCompanionBuilder
    = RoutineActionLogsCompanion Function({
  Value<int> id,
  Value<String> dateKey,
  Value<int?> routineId,
  Value<String> targetKind,
  Value<String> actionType,
  Value<String> fromTitle,
  Value<String?> toTitle,
  Value<String?> reason,
  Value<String?> painArea,
  Value<String?> followUp,
  Value<String> notes,
  Value<DateTime> createdAt,
});

class $$RoutineActionLogsTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineActionLogsTable> {
  $$RoutineActionLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetKind => $composableBuilder(
      column: $table.targetKind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get actionType => $composableBuilder(
      column: $table.actionType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromTitle => $composableBuilder(
      column: $table.fromTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toTitle => $composableBuilder(
      column: $table.toTitle, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get painArea => $composableBuilder(
      column: $table.painArea, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get followUp => $composableBuilder(
      column: $table.followUp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$RoutineActionLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineActionLogsTable> {
  $$RoutineActionLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetKind => $composableBuilder(
      column: $table.targetKind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get actionType => $composableBuilder(
      column: $table.actionType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromTitle => $composableBuilder(
      column: $table.fromTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toTitle => $composableBuilder(
      column: $table.toTitle, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get painArea => $composableBuilder(
      column: $table.painArea, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get followUp => $composableBuilder(
      column: $table.followUp, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$RoutineActionLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineActionLogsTable> {
  $$RoutineActionLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get routineId =>
      $composableBuilder(column: $table.routineId, builder: (column) => column);

  GeneratedColumn<String> get targetKind => $composableBuilder(
      column: $table.targetKind, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
      column: $table.actionType, builder: (column) => column);

  GeneratedColumn<String> get fromTitle =>
      $composableBuilder(column: $table.fromTitle, builder: (column) => column);

  GeneratedColumn<String> get toTitle =>
      $composableBuilder(column: $table.toTitle, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get painArea =>
      $composableBuilder(column: $table.painArea, builder: (column) => column);

  GeneratedColumn<String> get followUp =>
      $composableBuilder(column: $table.followUp, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RoutineActionLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RoutineActionLogsTable,
    RoutineActionLog,
    $$RoutineActionLogsTableFilterComposer,
    $$RoutineActionLogsTableOrderingComposer,
    $$RoutineActionLogsTableAnnotationComposer,
    $$RoutineActionLogsTableCreateCompanionBuilder,
    $$RoutineActionLogsTableUpdateCompanionBuilder,
    (
      RoutineActionLog,
      BaseReferences<_$AppDatabase, $RoutineActionLogsTable, RoutineActionLog>
    ),
    RoutineActionLog,
    PrefetchHooks Function()> {
  $$RoutineActionLogsTableTableManager(
      _$AppDatabase db, $RoutineActionLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineActionLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineActionLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineActionLogsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<int?> routineId = const Value.absent(),
            Value<String> targetKind = const Value.absent(),
            Value<String> actionType = const Value.absent(),
            Value<String> fromTitle = const Value.absent(),
            Value<String?> toTitle = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<String?> painArea = const Value.absent(),
            Value<String?> followUp = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RoutineActionLogsCompanion(
            id: id,
            dateKey: dateKey,
            routineId: routineId,
            targetKind: targetKind,
            actionType: actionType,
            fromTitle: fromTitle,
            toTitle: toTitle,
            reason: reason,
            painArea: painArea,
            followUp: followUp,
            notes: notes,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            Value<int?> routineId = const Value.absent(),
            required String targetKind,
            required String actionType,
            required String fromTitle,
            Value<String?> toTitle = const Value.absent(),
            Value<String?> reason = const Value.absent(),
            Value<String?> painArea = const Value.absent(),
            Value<String?> followUp = const Value.absent(),
            Value<String> notes = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RoutineActionLogsCompanion.insert(
            id: id,
            dateKey: dateKey,
            routineId: routineId,
            targetKind: targetKind,
            actionType: actionType,
            fromTitle: fromTitle,
            toTitle: toTitle,
            reason: reason,
            painArea: painArea,
            followUp: followUp,
            notes: notes,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RoutineActionLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RoutineActionLogsTable,
    RoutineActionLog,
    $$RoutineActionLogsTableFilterComposer,
    $$RoutineActionLogsTableOrderingComposer,
    $$RoutineActionLogsTableAnnotationComposer,
    $$RoutineActionLogsTableCreateCompanionBuilder,
    $$RoutineActionLogsTableUpdateCompanionBuilder,
    (
      RoutineActionLog,
      BaseReferences<_$AppDatabase, $RoutineActionLogsTable, RoutineActionLog>
    ),
    RoutineActionLog,
    PrefetchHooks Function()>;
typedef $$RoutineTemplatesTableCreateCompanionBuilder
    = RoutineTemplatesCompanion Function({
  Value<int> id,
  required String workdayMode,
  required String itemsJson,
  Value<DateTime> updatedAt,
});
typedef $$RoutineTemplatesTableUpdateCompanionBuilder
    = RoutineTemplatesCompanion Function({
  Value<int> id,
  Value<String> workdayMode,
  Value<String> itemsJson,
  Value<DateTime> updatedAt,
});

class $$RoutineTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineTemplatesTable> {
  $$RoutineTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get itemsJson => $composableBuilder(
      column: $table.itemsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$RoutineTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineTemplatesTable> {
  $$RoutineTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemsJson => $composableBuilder(
      column: $table.itemsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$RoutineTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineTemplatesTable> {
  $$RoutineTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workdayMode => $composableBuilder(
      column: $table.workdayMode, builder: (column) => column);

  GeneratedColumn<String> get itemsJson =>
      $composableBuilder(column: $table.itemsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$RoutineTemplatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RoutineTemplatesTable,
    RoutineTemplate,
    $$RoutineTemplatesTableFilterComposer,
    $$RoutineTemplatesTableOrderingComposer,
    $$RoutineTemplatesTableAnnotationComposer,
    $$RoutineTemplatesTableCreateCompanionBuilder,
    $$RoutineTemplatesTableUpdateCompanionBuilder,
    (
      RoutineTemplate,
      BaseReferences<_$AppDatabase, $RoutineTemplatesTable, RoutineTemplate>
    ),
    RoutineTemplate,
    PrefetchHooks Function()> {
  $$RoutineTemplatesTableTableManager(
      _$AppDatabase db, $RoutineTemplatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> workdayMode = const Value.absent(),
            Value<String> itemsJson = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RoutineTemplatesCompanion(
            id: id,
            workdayMode: workdayMode,
            itemsJson: itemsJson,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String workdayMode,
            required String itemsJson,
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              RoutineTemplatesCompanion.insert(
            id: id,
            workdayMode: workdayMode,
            itemsJson: itemsJson,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RoutineTemplatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RoutineTemplatesTable,
    RoutineTemplate,
    $$RoutineTemplatesTableFilterComposer,
    $$RoutineTemplatesTableOrderingComposer,
    $$RoutineTemplatesTableAnnotationComposer,
    $$RoutineTemplatesTableCreateCompanionBuilder,
    $$RoutineTemplatesTableUpdateCompanionBuilder,
    (
      RoutineTemplate,
      BaseReferences<_$AppDatabase, $RoutineTemplatesTable, RoutineTemplate>
    ),
    RoutineTemplate,
    PrefetchHooks Function()>;
typedef $$HydrationLogsTableCreateCompanionBuilder = HydrationLogsCompanion
    Function({
  Value<int> id,
  required String dateKey,
  required int amountMl,
  Value<DateTime> loggedAt,
});
typedef $$HydrationLogsTableUpdateCompanionBuilder = HydrationLogsCompanion
    Function({
  Value<int> id,
  Value<String> dateKey,
  Value<int> amountMl,
  Value<DateTime> loggedAt,
});

class $$HydrationLogsTableFilterComposer
    extends Composer<_$AppDatabase, $HydrationLogsTable> {
  $$HydrationLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountMl => $composableBuilder(
      column: $table.amountMl, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnFilters(column));
}

class $$HydrationLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $HydrationLogsTable> {
  $$HydrationLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountMl => $composableBuilder(
      column: $table.amountMl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
      column: $table.loggedAt, builder: (column) => ColumnOrderings(column));
}

class $$HydrationLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HydrationLogsTable> {
  $$HydrationLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);
}

class $$HydrationLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $HydrationLogsTable,
    HydrationLog,
    $$HydrationLogsTableFilterComposer,
    $$HydrationLogsTableOrderingComposer,
    $$HydrationLogsTableAnnotationComposer,
    $$HydrationLogsTableCreateCompanionBuilder,
    $$HydrationLogsTableUpdateCompanionBuilder,
    (
      HydrationLog,
      BaseReferences<_$AppDatabase, $HydrationLogsTable, HydrationLog>
    ),
    HydrationLog,
    PrefetchHooks Function()> {
  $$HydrationLogsTableTableManager(_$AppDatabase db, $HydrationLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HydrationLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HydrationLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HydrationLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<int> amountMl = const Value.absent(),
            Value<DateTime> loggedAt = const Value.absent(),
          }) =>
              HydrationLogsCompanion(
            id: id,
            dateKey: dateKey,
            amountMl: amountMl,
            loggedAt: loggedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required int amountMl,
            Value<DateTime> loggedAt = const Value.absent(),
          }) =>
              HydrationLogsCompanion.insert(
            id: id,
            dateKey: dateKey,
            amountMl: amountMl,
            loggedAt: loggedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$HydrationLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $HydrationLogsTable,
    HydrationLog,
    $$HydrationLogsTableFilterComposer,
    $$HydrationLogsTableOrderingComposer,
    $$HydrationLogsTableAnnotationComposer,
    $$HydrationLogsTableCreateCompanionBuilder,
    $$HydrationLogsTableUpdateCompanionBuilder,
    (
      HydrationLog,
      BaseReferences<_$AppDatabase, $HydrationLogsTable, HydrationLog>
    ),
    HydrationLog,
    PrefetchHooks Function()>;
typedef $$SleepLogsTableCreateCompanionBuilder = SleepLogsCompanion Function({
  Value<int> id,
  required String dateKey,
  required DateTime bedTime,
  required DateTime wakeTime,
  required int durationMinutes,
  required int qualityScore,
  Value<String> notes,
});
typedef $$SleepLogsTableUpdateCompanionBuilder = SleepLogsCompanion Function({
  Value<int> id,
  Value<String> dateKey,
  Value<DateTime> bedTime,
  Value<DateTime> wakeTime,
  Value<int> durationMinutes,
  Value<int> qualityScore,
  Value<String> notes,
});

class $$SleepLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get bedTime => $composableBuilder(
      column: $table.bedTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get wakeTime => $composableBuilder(
      column: $table.wakeTime, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $$SleepLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get bedTime => $composableBuilder(
      column: $table.bedTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get wakeTime => $composableBuilder(
      column: $table.wakeTime, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes => $composableBuilder(
      column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$SleepLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<DateTime> get bedTime =>
      $composableBuilder(column: $table.bedTime, builder: (column) => column);

  GeneratedColumn<DateTime> get wakeTime =>
      $composableBuilder(column: $table.wakeTime, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
      column: $table.durationMinutes, builder: (column) => column);

  GeneratedColumn<int> get qualityScore => $composableBuilder(
      column: $table.qualityScore, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$SleepLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SleepLogsTable,
    SleepLog,
    $$SleepLogsTableFilterComposer,
    $$SleepLogsTableOrderingComposer,
    $$SleepLogsTableAnnotationComposer,
    $$SleepLogsTableCreateCompanionBuilder,
    $$SleepLogsTableUpdateCompanionBuilder,
    (SleepLog, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLog>),
    SleepLog,
    PrefetchHooks Function()> {
  $$SleepLogsTableTableManager(_$AppDatabase db, $SleepLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<DateTime> bedTime = const Value.absent(),
            Value<DateTime> wakeTime = const Value.absent(),
            Value<int> durationMinutes = const Value.absent(),
            Value<int> qualityScore = const Value.absent(),
            Value<String> notes = const Value.absent(),
          }) =>
              SleepLogsCompanion(
            id: id,
            dateKey: dateKey,
            bedTime: bedTime,
            wakeTime: wakeTime,
            durationMinutes: durationMinutes,
            qualityScore: qualityScore,
            notes: notes,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required DateTime bedTime,
            required DateTime wakeTime,
            required int durationMinutes,
            required int qualityScore,
            Value<String> notes = const Value.absent(),
          }) =>
              SleepLogsCompanion.insert(
            id: id,
            dateKey: dateKey,
            bedTime: bedTime,
            wakeTime: wakeTime,
            durationMinutes: durationMinutes,
            qualityScore: qualityScore,
            notes: notes,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SleepLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SleepLogsTable,
    SleepLog,
    $$SleepLogsTableFilterComposer,
    $$SleepLogsTableOrderingComposer,
    $$SleepLogsTableAnnotationComposer,
    $$SleepLogsTableCreateCompanionBuilder,
    $$SleepLogsTableUpdateCompanionBuilder,
    (SleepLog, BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLog>),
    SleepLog,
    PrefetchHooks Function()>;
typedef $$BodyMeasurementsTableCreateCompanionBuilder
    = BodyMeasurementsCompanion Function({
  Value<int> id,
  required String dateKey,
  Value<int?> weightKgX10,
  Value<int?> heightCmX10,
  Value<int?> waistCmX10,
  Value<int?> chestCmX10,
  Value<int?> armCmX10,
  Value<int?> thighCmX10,
  Value<String?> photoPath,
  Value<String> dataSource,
  Value<DateTime> recordedAt,
});
typedef $$BodyMeasurementsTableUpdateCompanionBuilder
    = BodyMeasurementsCompanion Function({
  Value<int> id,
  Value<String> dateKey,
  Value<int?> weightKgX10,
  Value<int?> heightCmX10,
  Value<int?> waistCmX10,
  Value<int?> chestCmX10,
  Value<int?> armCmX10,
  Value<int?> thighCmX10,
  Value<String?> photoPath,
  Value<String> dataSource,
  Value<DateTime> recordedAt,
});

class $$BodyMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $BodyMeasurementsTable> {
  $$BodyMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get waistCmX10 => $composableBuilder(
      column: $table.waistCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get chestCmX10 => $composableBuilder(
      column: $table.chestCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get armCmX10 => $composableBuilder(
      column: $table.armCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get thighCmX10 => $composableBuilder(
      column: $table.thighCmX10, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));
}

class $$BodyMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyMeasurementsTable> {
  $$BodyMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get waistCmX10 => $composableBuilder(
      column: $table.waistCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get chestCmX10 => $composableBuilder(
      column: $table.chestCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get armCmX10 => $composableBuilder(
      column: $table.armCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get thighCmX10 => $composableBuilder(
      column: $table.thighCmX10, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get photoPath => $composableBuilder(
      column: $table.photoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));
}

class $$BodyMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyMeasurementsTable> {
  $$BodyMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<int> get weightKgX10 => $composableBuilder(
      column: $table.weightKgX10, builder: (column) => column);

  GeneratedColumn<int> get heightCmX10 => $composableBuilder(
      column: $table.heightCmX10, builder: (column) => column);

  GeneratedColumn<int> get waistCmX10 => $composableBuilder(
      column: $table.waistCmX10, builder: (column) => column);

  GeneratedColumn<int> get chestCmX10 => $composableBuilder(
      column: $table.chestCmX10, builder: (column) => column);

  GeneratedColumn<int> get armCmX10 =>
      $composableBuilder(column: $table.armCmX10, builder: (column) => column);

  GeneratedColumn<int> get thighCmX10 => $composableBuilder(
      column: $table.thighCmX10, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get dataSource => $composableBuilder(
      column: $table.dataSource, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);
}

class $$BodyMeasurementsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $BodyMeasurementsTable,
    BodyMeasurement,
    $$BodyMeasurementsTableFilterComposer,
    $$BodyMeasurementsTableOrderingComposer,
    $$BodyMeasurementsTableAnnotationComposer,
    $$BodyMeasurementsTableCreateCompanionBuilder,
    $$BodyMeasurementsTableUpdateCompanionBuilder,
    (
      BodyMeasurement,
      BaseReferences<_$AppDatabase, $BodyMeasurementsTable, BodyMeasurement>
    ),
    BodyMeasurement,
    PrefetchHooks Function()> {
  $$BodyMeasurementsTableTableManager(
      _$AppDatabase db, $BodyMeasurementsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyMeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyMeasurementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<int?> weightKgX10 = const Value.absent(),
            Value<int?> heightCmX10 = const Value.absent(),
            Value<int?> waistCmX10 = const Value.absent(),
            Value<int?> chestCmX10 = const Value.absent(),
            Value<int?> armCmX10 = const Value.absent(),
            Value<int?> thighCmX10 = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> dataSource = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
          }) =>
              BodyMeasurementsCompanion(
            id: id,
            dateKey: dateKey,
            weightKgX10: weightKgX10,
            heightCmX10: heightCmX10,
            waistCmX10: waistCmX10,
            chestCmX10: chestCmX10,
            armCmX10: armCmX10,
            thighCmX10: thighCmX10,
            photoPath: photoPath,
            dataSource: dataSource,
            recordedAt: recordedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            Value<int?> weightKgX10 = const Value.absent(),
            Value<int?> heightCmX10 = const Value.absent(),
            Value<int?> waistCmX10 = const Value.absent(),
            Value<int?> chestCmX10 = const Value.absent(),
            Value<int?> armCmX10 = const Value.absent(),
            Value<int?> thighCmX10 = const Value.absent(),
            Value<String?> photoPath = const Value.absent(),
            Value<String> dataSource = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
          }) =>
              BodyMeasurementsCompanion.insert(
            id: id,
            dateKey: dateKey,
            weightKgX10: weightKgX10,
            heightCmX10: heightCmX10,
            waistCmX10: waistCmX10,
            chestCmX10: chestCmX10,
            armCmX10: armCmX10,
            thighCmX10: thighCmX10,
            photoPath: photoPath,
            dataSource: dataSource,
            recordedAt: recordedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$BodyMeasurementsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $BodyMeasurementsTable,
    BodyMeasurement,
    $$BodyMeasurementsTableFilterComposer,
    $$BodyMeasurementsTableOrderingComposer,
    $$BodyMeasurementsTableAnnotationComposer,
    $$BodyMeasurementsTableCreateCompanionBuilder,
    $$BodyMeasurementsTableUpdateCompanionBuilder,
    (
      BodyMeasurement,
      BaseReferences<_$AppDatabase, $BodyMeasurementsTable, BodyMeasurement>
    ),
    BodyMeasurement,
    PrefetchHooks Function()>;
typedef $$RecommendationLogsTableCreateCompanionBuilder
    = RecommendationLogsCompanion Function({
  Value<int> id,
  required String dateKey,
  required String kind,
  required String title,
  required String reason,
  required String dataUsed,
  required String targetComparison,
  Value<int> priority,
  Value<int?> estimatedDurationMinutes,
  Value<String> status,
  Value<String> alternativesJson,
  Value<String?> evaluationOutcome,
  Value<DateTime> createdAt,
});
typedef $$RecommendationLogsTableUpdateCompanionBuilder
    = RecommendationLogsCompanion Function({
  Value<int> id,
  Value<String> dateKey,
  Value<String> kind,
  Value<String> title,
  Value<String> reason,
  Value<String> dataUsed,
  Value<String> targetComparison,
  Value<int> priority,
  Value<int?> estimatedDurationMinutes,
  Value<String> status,
  Value<String> alternativesJson,
  Value<String?> evaluationOutcome,
  Value<DateTime> createdAt,
});

class $$RecommendationLogsTableFilterComposer
    extends Composer<_$AppDatabase, $RecommendationLogsTable> {
  $$RecommendationLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dataUsed => $composableBuilder(
      column: $table.dataUsed, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetComparison => $composableBuilder(
      column: $table.targetComparison,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedDurationMinutes => $composableBuilder(
      column: $table.estimatedDurationMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get evaluationOutcome => $composableBuilder(
      column: $table.evaluationOutcome,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$RecommendationLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecommendationLogsTable> {
  $$RecommendationLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason => $composableBuilder(
      column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dataUsed => $composableBuilder(
      column: $table.dataUsed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetComparison => $composableBuilder(
      column: $table.targetComparison,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get priority => $composableBuilder(
      column: $table.priority, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedDurationMinutes => $composableBuilder(
      column: $table.estimatedDurationMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get evaluationOutcome => $composableBuilder(
      column: $table.evaluationOutcome,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$RecommendationLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecommendationLogsTable> {
  $$RecommendationLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get dataUsed =>
      $composableBuilder(column: $table.dataUsed, builder: (column) => column);

  GeneratedColumn<String> get targetComparison => $composableBuilder(
      column: $table.targetComparison, builder: (column) => column);

  GeneratedColumn<int> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<int> get estimatedDurationMinutes => $composableBuilder(
      column: $table.estimatedDurationMinutes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get alternativesJson => $composableBuilder(
      column: $table.alternativesJson, builder: (column) => column);

  GeneratedColumn<String> get evaluationOutcome => $composableBuilder(
      column: $table.evaluationOutcome, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$RecommendationLogsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $RecommendationLogsTable,
    RecommendationLog,
    $$RecommendationLogsTableFilterComposer,
    $$RecommendationLogsTableOrderingComposer,
    $$RecommendationLogsTableAnnotationComposer,
    $$RecommendationLogsTableCreateCompanionBuilder,
    $$RecommendationLogsTableUpdateCompanionBuilder,
    (
      RecommendationLog,
      BaseReferences<_$AppDatabase, $RecommendationLogsTable, RecommendationLog>
    ),
    RecommendationLog,
    PrefetchHooks Function()> {
  $$RecommendationLogsTableTableManager(
      _$AppDatabase db, $RecommendationLogsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecommendationLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecommendationLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecommendationLogsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> kind = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> reason = const Value.absent(),
            Value<String> dataUsed = const Value.absent(),
            Value<String> targetComparison = const Value.absent(),
            Value<int> priority = const Value.absent(),
            Value<int?> estimatedDurationMinutes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> alternativesJson = const Value.absent(),
            Value<String?> evaluationOutcome = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RecommendationLogsCompanion(
            id: id,
            dateKey: dateKey,
            kind: kind,
            title: title,
            reason: reason,
            dataUsed: dataUsed,
            targetComparison: targetComparison,
            priority: priority,
            estimatedDurationMinutes: estimatedDurationMinutes,
            status: status,
            alternativesJson: alternativesJson,
            evaluationOutcome: evaluationOutcome,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String dateKey,
            required String kind,
            required String title,
            required String reason,
            required String dataUsed,
            required String targetComparison,
            Value<int> priority = const Value.absent(),
            Value<int?> estimatedDurationMinutes = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<String> alternativesJson = const Value.absent(),
            Value<String?> evaluationOutcome = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              RecommendationLogsCompanion.insert(
            id: id,
            dateKey: dateKey,
            kind: kind,
            title: title,
            reason: reason,
            dataUsed: dataUsed,
            targetComparison: targetComparison,
            priority: priority,
            estimatedDurationMinutes: estimatedDurationMinutes,
            status: status,
            alternativesJson: alternativesJson,
            evaluationOutcome: evaluationOutcome,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$RecommendationLogsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $RecommendationLogsTable,
    RecommendationLog,
    $$RecommendationLogsTableFilterComposer,
    $$RecommendationLogsTableOrderingComposer,
    $$RecommendationLogsTableAnnotationComposer,
    $$RecommendationLogsTableCreateCompanionBuilder,
    $$RecommendationLogsTableUpdateCompanionBuilder,
    (
      RecommendationLog,
      BaseReferences<_$AppDatabase, $RecommendationLogsTable, RecommendationLog>
    ),
    RecommendationLog,
    PrefetchHooks Function()>;
typedef $$InAppNotificationsTableCreateCompanionBuilder
    = InAppNotificationsCompanion Function({
  Value<int> id,
  required int notificationId,
  Value<int?> routineId,
  required String dateKey,
  required String title,
  required String body,
  required DateTime scheduledAt,
  Value<bool> isCanceled,
  Value<bool> isRead,
  Value<DateTime> createdAt,
});
typedef $$InAppNotificationsTableUpdateCompanionBuilder
    = InAppNotificationsCompanion Function({
  Value<int> id,
  Value<int> notificationId,
  Value<int?> routineId,
  Value<String> dateKey,
  Value<String> title,
  Value<String> body,
  Value<DateTime> scheduledAt,
  Value<bool> isCanceled,
  Value<bool> isRead,
  Value<DateTime> createdAt,
});

class $$InAppNotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $InAppNotificationsTable> {
  $$InAppNotificationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get notificationId => $composableBuilder(
      column: $table.notificationId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get scheduledAt => $composableBuilder(
      column: $table.scheduledAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCanceled => $composableBuilder(
      column: $table.isCanceled, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$InAppNotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $InAppNotificationsTable> {
  $$InAppNotificationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get notificationId => $composableBuilder(
      column: $table.notificationId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get routineId => $composableBuilder(
      column: $table.routineId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get dateKey => $composableBuilder(
      column: $table.dateKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get body => $composableBuilder(
      column: $table.body, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get scheduledAt => $composableBuilder(
      column: $table.scheduledAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCanceled => $composableBuilder(
      column: $table.isCanceled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$InAppNotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $InAppNotificationsTable> {
  $$InAppNotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get notificationId => $composableBuilder(
      column: $table.notificationId, builder: (column) => column);

  GeneratedColumn<int> get routineId =>
      $composableBuilder(column: $table.routineId, builder: (column) => column);

  GeneratedColumn<String> get dateKey =>
      $composableBuilder(column: $table.dateKey, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledAt => $composableBuilder(
      column: $table.scheduledAt, builder: (column) => column);

  GeneratedColumn<bool> get isCanceled => $composableBuilder(
      column: $table.isCanceled, builder: (column) => column);

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$InAppNotificationsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $InAppNotificationsTable,
    InAppNotification,
    $$InAppNotificationsTableFilterComposer,
    $$InAppNotificationsTableOrderingComposer,
    $$InAppNotificationsTableAnnotationComposer,
    $$InAppNotificationsTableCreateCompanionBuilder,
    $$InAppNotificationsTableUpdateCompanionBuilder,
    (
      InAppNotification,
      BaseReferences<_$AppDatabase, $InAppNotificationsTable, InAppNotification>
    ),
    InAppNotification,
    PrefetchHooks Function()> {
  $$InAppNotificationsTableTableManager(
      _$AppDatabase db, $InAppNotificationsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InAppNotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InAppNotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InAppNotificationsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> notificationId = const Value.absent(),
            Value<int?> routineId = const Value.absent(),
            Value<String> dateKey = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String> body = const Value.absent(),
            Value<DateTime> scheduledAt = const Value.absent(),
            Value<bool> isCanceled = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              InAppNotificationsCompanion(
            id: id,
            notificationId: notificationId,
            routineId: routineId,
            dateKey: dateKey,
            title: title,
            body: body,
            scheduledAt: scheduledAt,
            isCanceled: isCanceled,
            isRead: isRead,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int notificationId,
            Value<int?> routineId = const Value.absent(),
            required String dateKey,
            required String title,
            required String body,
            required DateTime scheduledAt,
            Value<bool> isCanceled = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
          }) =>
              InAppNotificationsCompanion.insert(
            id: id,
            notificationId: notificationId,
            routineId: routineId,
            dateKey: dateKey,
            title: title,
            body: body,
            scheduledAt: scheduledAt,
            isCanceled: isCanceled,
            isRead: isRead,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$InAppNotificationsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $InAppNotificationsTable,
    InAppNotification,
    $$InAppNotificationsTableFilterComposer,
    $$InAppNotificationsTableOrderingComposer,
    $$InAppNotificationsTableAnnotationComposer,
    $$InAppNotificationsTableCreateCompanionBuilder,
    $$InAppNotificationsTableUpdateCompanionBuilder,
    (
      InAppNotification,
      BaseReferences<_$AppDatabase, $InAppNotificationsTable, InAppNotification>
    ),
    InAppNotification,
    PrefetchHooks Function()>;
typedef $$ConsentRecordsTableCreateCompanionBuilder = ConsentRecordsCompanion
    Function({
  Value<int> id,
  required String consentType,
  required String version,
  required bool accepted,
  Value<DateTime> acceptedAt,
});
typedef $$ConsentRecordsTableUpdateCompanionBuilder = ConsentRecordsCompanion
    Function({
  Value<int> id,
  Value<String> consentType,
  Value<String> version,
  Value<bool> accepted,
  Value<DateTime> acceptedAt,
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
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get consentType => $composableBuilder(
      column: $table.consentType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get accepted => $composableBuilder(
      column: $table.accepted, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get acceptedAt => $composableBuilder(
      column: $table.acceptedAt, builder: (column) => ColumnFilters(column));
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
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get consentType => $composableBuilder(
      column: $table.consentType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get version => $composableBuilder(
      column: $table.version, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get accepted => $composableBuilder(
      column: $table.accepted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get acceptedAt => $composableBuilder(
      column: $table.acceptedAt, builder: (column) => ColumnOrderings(column));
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
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get consentType => $composableBuilder(
      column: $table.consentType, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  GeneratedColumn<bool> get accepted =>
      $composableBuilder(column: $table.accepted, builder: (column) => column);

  GeneratedColumn<DateTime> get acceptedAt => $composableBuilder(
      column: $table.acceptedAt, builder: (column) => column);
}

class $$ConsentRecordsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ConsentRecordsTable,
    ConsentRecord,
    $$ConsentRecordsTableFilterComposer,
    $$ConsentRecordsTableOrderingComposer,
    $$ConsentRecordsTableAnnotationComposer,
    $$ConsentRecordsTableCreateCompanionBuilder,
    $$ConsentRecordsTableUpdateCompanionBuilder,
    (
      ConsentRecord,
      BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRecord>
    ),
    ConsentRecord,
    PrefetchHooks Function()> {
  $$ConsentRecordsTableTableManager(
      _$AppDatabase db, $ConsentRecordsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConsentRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConsentRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConsentRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> consentType = const Value.absent(),
            Value<String> version = const Value.absent(),
            Value<bool> accepted = const Value.absent(),
            Value<DateTime> acceptedAt = const Value.absent(),
          }) =>
              ConsentRecordsCompanion(
            id: id,
            consentType: consentType,
            version: version,
            accepted: accepted,
            acceptedAt: acceptedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String consentType,
            required String version,
            required bool accepted,
            Value<DateTime> acceptedAt = const Value.absent(),
          }) =>
              ConsentRecordsCompanion.insert(
            id: id,
            consentType: consentType,
            version: version,
            accepted: accepted,
            acceptedAt: acceptedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ConsentRecordsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ConsentRecordsTable,
    ConsentRecord,
    $$ConsentRecordsTableFilterComposer,
    $$ConsentRecordsTableOrderingComposer,
    $$ConsentRecordsTableAnnotationComposer,
    $$ConsentRecordsTableCreateCompanionBuilder,
    $$ConsentRecordsTableUpdateCompanionBuilder,
    (
      ConsentRecord,
      BaseReferences<_$AppDatabase, $ConsentRecordsTable, ConsentRecord>
    ),
    ConsentRecord,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$NutritionTargetsTableTableManager get nutritionTargets =>
      $$NutritionTargetsTableTableManager(_db, _db.nutritionTargets);
  $$FoodItemsTableTableManager get foodItems =>
      $$FoodItemsTableTableManager(_db, _db.foodItems);
  $$FoodPortionsTableTableManager get foodPortions =>
      $$FoodPortionsTableTableManager(_db, _db.foodPortions);
  $$FoodRecipesTableTableManager get foodRecipes =>
      $$FoodRecipesTableTableManager(_db, _db.foodRecipes);
  $$FoodRecipeIngredientsTableTableManager get foodRecipeIngredients =>
      $$FoodRecipeIngredientsTableTableManager(_db, _db.foodRecipeIngredients);
  $$FoodDiaryEntriesTableTableManager get foodDiaryEntries =>
      $$FoodDiaryEntriesTableTableManager(_db, _db.foodDiaryEntries);
  $$MealPlanEntriesTableTableManager get mealPlanEntries =>
      $$MealPlanEntriesTableTableManager(_db, _db.mealPlanEntries);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$WorkoutSetsTableTableManager get workoutSets =>
      $$WorkoutSetsTableTableManager(_db, _db.workoutSets);
  $$DailyRoutinesTableTableManager get dailyRoutines =>
      $$DailyRoutinesTableTableManager(_db, _db.dailyRoutines);
  $$RoutineActionLogsTableTableManager get routineActionLogs =>
      $$RoutineActionLogsTableTableManager(_db, _db.routineActionLogs);
  $$RoutineTemplatesTableTableManager get routineTemplates =>
      $$RoutineTemplatesTableTableManager(_db, _db.routineTemplates);
  $$HydrationLogsTableTableManager get hydrationLogs =>
      $$HydrationLogsTableTableManager(_db, _db.hydrationLogs);
  $$SleepLogsTableTableManager get sleepLogs =>
      $$SleepLogsTableTableManager(_db, _db.sleepLogs);
  $$BodyMeasurementsTableTableManager get bodyMeasurements =>
      $$BodyMeasurementsTableTableManager(_db, _db.bodyMeasurements);
  $$RecommendationLogsTableTableManager get recommendationLogs =>
      $$RecommendationLogsTableTableManager(_db, _db.recommendationLogs);
  $$InAppNotificationsTableTableManager get inAppNotifications =>
      $$InAppNotificationsTableTableManager(_db, _db.inAppNotifications);
  $$ConsentRecordsTableTableManager get consentRecords =>
      $$ConsentRecordsTableTableManager(_db, _db.consentRecords);
}
