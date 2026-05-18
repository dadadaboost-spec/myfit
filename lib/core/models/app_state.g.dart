// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_state.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAppStateCollection on Isar {
  IsarCollection<AppState> get appStates => this.collection();
}

const AppStateSchema = CollectionSchema(
  name: r'AppState',
  id: 1654108076232756,
  properties: {
    r'ageYears': PropertySchema(
      id: 0,
      name: r'ageYears',
      type: IsarType.long,
    ),
    r'carbsTarget': PropertySchema(
      id: 1,
      name: r'carbsTarget',
      type: IsarType.long,
    ),
    r'fatsTarget': PropertySchema(
      id: 2,
      name: r'fatsTarget',
      type: IsarType.long,
    ),
    r'goal': PropertySchema(
      id: 3,
      name: r'goal',
      type: IsarType.string,
    ),
    r'heightCm': PropertySchema(
      id: 4,
      name: r'heightCm',
      type: IsarType.long,
    ),
    r'kcalTarget': PropertySchema(
      id: 5,
      name: r'kcalTarget',
      type: IsarType.long,
    ),
    r'programStartDate': PropertySchema(
      id: 6,
      name: r'programStartDate',
      type: IsarType.dateTime,
    ),
    r'proteinTargetMax': PropertySchema(
      id: 7,
      name: r'proteinTargetMax',
      type: IsarType.long,
    ),
    r'proteinTargetMin': PropertySchema(
      id: 8,
      name: r'proteinTargetMin',
      type: IsarType.long,
    ),
    r'seedVersion': PropertySchema(
      id: 9,
      name: r'seedVersion',
      type: IsarType.long,
    ),
    r'waterTargetMl': PropertySchema(
      id: 10,
      name: r'waterTargetMl',
      type: IsarType.long,
    ),
    r'weightKg': PropertySchema(
      id: 11,
      name: r'weightKg',
      type: IsarType.double,
    )
  },
  estimateSize: _appStateEstimateSize,
  serialize: _appStateSerialize,
  deserialize: _appStateDeserialize,
  deserializeProp: _appStateDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _appStateGetId,
  getLinks: _appStateGetLinks,
  attach: _appStateAttach,
  version: '3.3.2',
);

int _appStateEstimateSize(
  AppState object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.goal.length * 3;
  return bytesCount;
}

void _appStateSerialize(
  AppState object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.ageYears);
  writer.writeLong(offsets[1], object.carbsTarget);
  writer.writeLong(offsets[2], object.fatsTarget);
  writer.writeString(offsets[3], object.goal);
  writer.writeLong(offsets[4], object.heightCm);
  writer.writeLong(offsets[5], object.kcalTarget);
  writer.writeDateTime(offsets[6], object.programStartDate);
  writer.writeLong(offsets[7], object.proteinTargetMax);
  writer.writeLong(offsets[8], object.proteinTargetMin);
  writer.writeLong(offsets[9], object.seedVersion);
  writer.writeLong(offsets[10], object.waterTargetMl);
  writer.writeDouble(offsets[11], object.weightKg);
}

AppState _appStateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AppState();
  object.ageYears = reader.readLongOrNull(offsets[0]);
  object.carbsTarget = reader.readLong(offsets[1]);
  object.fatsTarget = reader.readLong(offsets[2]);
  object.goal = reader.readString(offsets[3]);
  object.heightCm = reader.readLong(offsets[4]);
  object.id = id;
  object.kcalTarget = reader.readLong(offsets[5]);
  object.programStartDate = reader.readDateTimeOrNull(offsets[6]);
  object.proteinTargetMax = reader.readLong(offsets[7]);
  object.proteinTargetMin = reader.readLong(offsets[8]);
  object.seedVersion = reader.readLong(offsets[9]);
  object.waterTargetMl = reader.readLong(offsets[10]);
  object.weightKg = reader.readDouble(offsets[11]);
  return object;
}

P _appStateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLongOrNull(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    case 9:
      return (reader.readLong(offset)) as P;
    case 10:
      return (reader.readLong(offset)) as P;
    case 11:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _appStateGetId(AppState object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _appStateGetLinks(AppState object) {
  return [];
}

void _appStateAttach(IsarCollection<dynamic> col, Id id, AppState object) {
  object.id = id;
}

extension AppStateQueryWhereSort on QueryBuilder<AppState, AppState, QWhere> {
  QueryBuilder<AppState, AppState, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AppStateQueryWhere on QueryBuilder<AppState, AppState, QWhereClause> {
  QueryBuilder<AppState, AppState, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<AppState, AppState, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<AppState, AppState, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<AppState, AppState, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension AppStateQueryFilter
    on QueryBuilder<AppState, AppState, QFilterCondition> {
  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'ageYears',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'ageYears',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'ageYears',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'ageYears',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'ageYears',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> ageYearsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'ageYears',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> carbsTargetEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'carbsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      carbsTargetGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'carbsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> carbsTargetLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'carbsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> carbsTargetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'carbsTarget',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> fatsTargetEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fatsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> fatsTargetGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fatsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> fatsTargetLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fatsTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> fatsTargetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fatsTarget',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'goal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'goal',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'goal',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'goal',
        value: '',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> goalIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'goal',
        value: '',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> heightCmEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'heightCm',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> heightCmGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'heightCm',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> heightCmLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'heightCm',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> heightCmBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'heightCm',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> kcalTargetEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'kcalTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> kcalTargetGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'kcalTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> kcalTargetLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'kcalTarget',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> kcalTargetBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'kcalTarget',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'programStartDate',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'programStartDate',
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'programStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'programStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'programStartDate',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      programStartDateBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'programStartDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMaxEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'proteinTargetMax',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMaxGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'proteinTargetMax',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMaxLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'proteinTargetMax',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMaxBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'proteinTargetMax',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMinEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'proteinTargetMin',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMinGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'proteinTargetMin',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMinLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'proteinTargetMin',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      proteinTargetMinBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'proteinTargetMin',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> seedVersionEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'seedVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      seedVersionGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'seedVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> seedVersionLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'seedVersion',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> seedVersionBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'seedVersion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> waterTargetMlEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waterTargetMl',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition>
      waterTargetMlGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waterTargetMl',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> waterTargetMlLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waterTargetMl',
        value: value,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> waterTargetMlBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waterTargetMl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> weightKgEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> weightKgGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> weightKgLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'weightKg',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<AppState, AppState, QAfterFilterCondition> weightKgBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'weightKg',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension AppStateQueryObject
    on QueryBuilder<AppState, AppState, QFilterCondition> {}

extension AppStateQueryLinks
    on QueryBuilder<AppState, AppState, QFilterCondition> {}

extension AppStateQuerySortBy on QueryBuilder<AppState, AppState, QSortBy> {
  QueryBuilder<AppState, AppState, QAfterSortBy> sortByAgeYears() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageYears', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByAgeYearsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageYears', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByCarbsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'carbsTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByCarbsTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'carbsTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByFatsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatsTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByFatsTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatsTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goal', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goal', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByHeightCm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heightCm', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByHeightCmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heightCm', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByKcalTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kcalTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByKcalTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kcalTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProgramStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'programStartDate', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProgramStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'programStartDate', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProteinTargetMax() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMax', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProteinTargetMaxDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMax', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProteinTargetMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMin', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByProteinTargetMinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMin', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortBySeedVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seedVersion', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortBySeedVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seedVersion', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByWaterTargetMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTargetMl', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByWaterTargetMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTargetMl', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByWeightKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weightKg', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> sortByWeightKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weightKg', Sort.desc);
    });
  }
}

extension AppStateQuerySortThenBy
    on QueryBuilder<AppState, AppState, QSortThenBy> {
  QueryBuilder<AppState, AppState, QAfterSortBy> thenByAgeYears() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageYears', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByAgeYearsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'ageYears', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByCarbsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'carbsTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByCarbsTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'carbsTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByFatsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatsTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByFatsTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatsTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByGoal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goal', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByGoalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'goal', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByHeightCm() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heightCm', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByHeightCmDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'heightCm', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByKcalTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kcalTarget', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByKcalTargetDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'kcalTarget', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProgramStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'programStartDate', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProgramStartDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'programStartDate', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProteinTargetMax() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMax', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProteinTargetMaxDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMax', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProteinTargetMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMin', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByProteinTargetMinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'proteinTargetMin', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenBySeedVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seedVersion', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenBySeedVersionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'seedVersion', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByWaterTargetMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTargetMl', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByWaterTargetMlDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waterTargetMl', Sort.desc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByWeightKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weightKg', Sort.asc);
    });
  }

  QueryBuilder<AppState, AppState, QAfterSortBy> thenByWeightKgDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'weightKg', Sort.desc);
    });
  }
}

extension AppStateQueryWhereDistinct
    on QueryBuilder<AppState, AppState, QDistinct> {
  QueryBuilder<AppState, AppState, QDistinct> distinctByAgeYears() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'ageYears');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByCarbsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'carbsTarget');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByFatsTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fatsTarget');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByGoal(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'goal', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByHeightCm() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'heightCm');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByKcalTarget() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'kcalTarget');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByProgramStartDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'programStartDate');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByProteinTargetMax() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'proteinTargetMax');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByProteinTargetMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'proteinTargetMin');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctBySeedVersion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'seedVersion');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByWaterTargetMl() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waterTargetMl');
    });
  }

  QueryBuilder<AppState, AppState, QDistinct> distinctByWeightKg() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'weightKg');
    });
  }
}

extension AppStateQueryProperty
    on QueryBuilder<AppState, AppState, QQueryProperty> {
  QueryBuilder<AppState, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<AppState, int?, QQueryOperations> ageYearsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'ageYears');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> carbsTargetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'carbsTarget');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> fatsTargetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fatsTarget');
    });
  }

  QueryBuilder<AppState, String, QQueryOperations> goalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'goal');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> heightCmProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'heightCm');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> kcalTargetProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'kcalTarget');
    });
  }

  QueryBuilder<AppState, DateTime?, QQueryOperations>
      programStartDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'programStartDate');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> proteinTargetMaxProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'proteinTargetMax');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> proteinTargetMinProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'proteinTargetMin');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> seedVersionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'seedVersion');
    });
  }

  QueryBuilder<AppState, int, QQueryOperations> waterTargetMlProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waterTargetMl');
    });
  }

  QueryBuilder<AppState, double, QQueryOperations> weightKgProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'weightKg');
    });
  }
}
