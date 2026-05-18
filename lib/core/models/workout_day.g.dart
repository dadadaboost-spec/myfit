// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_day.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWorkoutDayCollection on Isar {
  IsarCollection<WorkoutDay> get workoutDays => this.collection();
}

const WorkoutDaySchema = CollectionSchema(
  name: r'WorkoutDay',
  id: -4762805992237525,
  properties: {
    r'blocks': PropertySchema(
      id: 0,
      name: r'blocks',
      type: IsarType.objectList,
      target: r'WorkoutBlock',
    ),
    r'dayNum': PropertySchema(
      id: 1,
      name: r'dayNum',
      type: IsarType.long,
    ),
    r'estimatedMin': PropertySchema(
      id: 2,
      name: r'estimatedMin',
      type: IsarType.long,
    ),
    r'name': PropertySchema(
      id: 3,
      name: r'name',
      type: IsarType.string,
    ),
    r'warmup': PropertySchema(
      id: 4,
      name: r'warmup',
      type: IsarType.objectList,
      target: r'WarmupStep',
    )
  },
  estimateSize: _workoutDayEstimateSize,
  serialize: _workoutDaySerialize,
  deserialize: _workoutDayDeserialize,
  deserializeProp: _workoutDayDeserializeProp,
  idName: r'id',
  indexes: {
    r'dayNum': IndexSchema(
      id: -6962085941053261,
      name: r'dayNum',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'dayNum',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {
    r'WorkoutBlock': WorkoutBlockSchema,
    r'WarmupStep': WarmupStepSchema
  },
  getId: _workoutDayGetId,
  getLinks: _workoutDayGetLinks,
  attach: _workoutDayAttach,
  version: '3.3.2',
);

int _workoutDayEstimateSize(
  WorkoutDay object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.blocks.length * 3;
  {
    final offsets = allOffsets[WorkoutBlock]!;
    for (var i = 0; i < object.blocks.length; i++) {
      final value = object.blocks[i];
      bytesCount += WorkoutBlockSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.warmup.length * 3;
  {
    final offsets = allOffsets[WarmupStep]!;
    for (var i = 0; i < object.warmup.length; i++) {
      final value = object.warmup[i];
      bytesCount += WarmupStepSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _workoutDaySerialize(
  WorkoutDay object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObjectList<WorkoutBlock>(
    offsets[0],
    allOffsets,
    WorkoutBlockSchema.serialize,
    object.blocks,
  );
  writer.writeLong(offsets[1], object.dayNum);
  writer.writeLong(offsets[2], object.estimatedMin);
  writer.writeString(offsets[3], object.name);
  writer.writeObjectList<WarmupStep>(
    offsets[4],
    allOffsets,
    WarmupStepSchema.serialize,
    object.warmup,
  );
}

WorkoutDay _workoutDayDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WorkoutDay();
  object.blocks = reader.readObjectList<WorkoutBlock>(
        offsets[0],
        WorkoutBlockSchema.deserialize,
        allOffsets,
        WorkoutBlock(),
      ) ??
      [];
  object.dayNum = reader.readLong(offsets[1]);
  object.estimatedMin = reader.readLong(offsets[2]);
  object.id = id;
  object.name = reader.readString(offsets[3]);
  object.warmup = reader.readObjectList<WarmupStep>(
        offsets[4],
        WarmupStepSchema.deserialize,
        allOffsets,
        WarmupStep(),
      ) ??
      [];
  return object;
}

P _workoutDayDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectList<WorkoutBlock>(
            offset,
            WorkoutBlockSchema.deserialize,
            allOffsets,
            WorkoutBlock(),
          ) ??
          []) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readObjectList<WarmupStep>(
            offset,
            WarmupStepSchema.deserialize,
            allOffsets,
            WarmupStep(),
          ) ??
          []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _workoutDayGetId(WorkoutDay object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _workoutDayGetLinks(WorkoutDay object) {
  return [];
}

void _workoutDayAttach(IsarCollection<dynamic> col, Id id, WorkoutDay object) {
  object.id = id;
}

extension WorkoutDayByIndex on IsarCollection<WorkoutDay> {
  Future<WorkoutDay?> getByDayNum(int dayNum) {
    return getByIndex(r'dayNum', [dayNum]);
  }

  WorkoutDay? getByDayNumSync(int dayNum) {
    return getByIndexSync(r'dayNum', [dayNum]);
  }

  Future<bool> deleteByDayNum(int dayNum) {
    return deleteByIndex(r'dayNum', [dayNum]);
  }

  bool deleteByDayNumSync(int dayNum) {
    return deleteByIndexSync(r'dayNum', [dayNum]);
  }

  Future<List<WorkoutDay?>> getAllByDayNum(List<int> dayNumValues) {
    final values = dayNumValues.map((e) => [e]).toList();
    return getAllByIndex(r'dayNum', values);
  }

  List<WorkoutDay?> getAllByDayNumSync(List<int> dayNumValues) {
    final values = dayNumValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'dayNum', values);
  }

  Future<int> deleteAllByDayNum(List<int> dayNumValues) {
    final values = dayNumValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'dayNum', values);
  }

  int deleteAllByDayNumSync(List<int> dayNumValues) {
    final values = dayNumValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'dayNum', values);
  }

  Future<Id> putByDayNum(WorkoutDay object) {
    return putByIndex(r'dayNum', object);
  }

  Id putByDayNumSync(WorkoutDay object, {bool saveLinks = true}) {
    return putByIndexSync(r'dayNum', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDayNum(List<WorkoutDay> objects) {
    return putAllByIndex(r'dayNum', objects);
  }

  List<Id> putAllByDayNumSync(List<WorkoutDay> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'dayNum', objects, saveLinks: saveLinks);
  }
}

extension WorkoutDayQueryWhereSort
    on QueryBuilder<WorkoutDay, WorkoutDay, QWhere> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhere> anyDayNum() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'dayNum'),
      );
    });
  }
}

extension WorkoutDayQueryWhere
    on QueryBuilder<WorkoutDay, WorkoutDay, QWhereClause> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> idBetween(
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

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> dayNumEqualTo(
      int dayNum) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'dayNum',
        value: [dayNum],
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> dayNumNotEqualTo(
      int dayNum) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dayNum',
              lower: [],
              upper: [dayNum],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dayNum',
              lower: [dayNum],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dayNum',
              lower: [dayNum],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'dayNum',
              lower: [],
              upper: [dayNum],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> dayNumGreaterThan(
    int dayNum, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'dayNum',
        lower: [dayNum],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> dayNumLessThan(
    int dayNum, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'dayNum',
        lower: [],
        upper: [dayNum],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterWhereClause> dayNumBetween(
    int lowerDayNum,
    int upperDayNum, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'dayNum',
        lower: [lowerDayNum],
        includeLower: includeLower,
        upper: [upperDayNum],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension WorkoutDayQueryFilter
    on QueryBuilder<WorkoutDay, WorkoutDay, QFilterCondition> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      blocksLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> blocksIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      blocksIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      blocksLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      blocksLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      blocksLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'blocks',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> dayNumEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dayNum',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> dayNumGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dayNum',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> dayNumLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dayNum',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> dayNumBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dayNum',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      estimatedMinEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estimatedMin',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      estimatedMinGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estimatedMin',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      estimatedMinLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estimatedMin',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      estimatedMinBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estimatedMin',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> idBetween(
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

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      warmupLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> warmupIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      warmupIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      warmupLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      warmupLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition>
      warmupLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'warmup',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension WorkoutDayQueryObject
    on QueryBuilder<WorkoutDay, WorkoutDay, QFilterCondition> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> blocksElement(
      FilterQuery<WorkoutBlock> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'blocks');
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterFilterCondition> warmupElement(
      FilterQuery<WarmupStep> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'warmup');
    });
  }
}

extension WorkoutDayQueryLinks
    on QueryBuilder<WorkoutDay, WorkoutDay, QFilterCondition> {}

extension WorkoutDayQuerySortBy
    on QueryBuilder<WorkoutDay, WorkoutDay, QSortBy> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByDayNum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayNum', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByDayNumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayNum', Sort.desc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByEstimatedMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimatedMin', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByEstimatedMinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimatedMin', Sort.desc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension WorkoutDayQuerySortThenBy
    on QueryBuilder<WorkoutDay, WorkoutDay, QSortThenBy> {
  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByDayNum() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayNum', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByDayNumDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'dayNum', Sort.desc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByEstimatedMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimatedMin', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByEstimatedMinDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estimatedMin', Sort.desc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension WorkoutDayQueryWhereDistinct
    on QueryBuilder<WorkoutDay, WorkoutDay, QDistinct> {
  QueryBuilder<WorkoutDay, WorkoutDay, QDistinct> distinctByDayNum() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dayNum');
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QDistinct> distinctByEstimatedMin() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estimatedMin');
    });
  }

  QueryBuilder<WorkoutDay, WorkoutDay, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }
}

extension WorkoutDayQueryProperty
    on QueryBuilder<WorkoutDay, WorkoutDay, QQueryProperty> {
  QueryBuilder<WorkoutDay, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WorkoutDay, List<WorkoutBlock>, QQueryOperations>
      blocksProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'blocks');
    });
  }

  QueryBuilder<WorkoutDay, int, QQueryOperations> dayNumProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dayNum');
    });
  }

  QueryBuilder<WorkoutDay, int, QQueryOperations> estimatedMinProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estimatedMin');
    });
  }

  QueryBuilder<WorkoutDay, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }

  QueryBuilder<WorkoutDay, List<WarmupStep>, QQueryOperations>
      warmupProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'warmup');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const WorkoutBlockSchema = Schema(
  name: r'WorkoutBlock',
  id: 1772508146796241,
  properties: {
    r'reps': PropertySchema(
      id: 0,
      name: r'reps',
      type: IsarType.string,
    ),
    r'restSec': PropertySchema(
      id: 1,
      name: r'restSec',
      type: IsarType.long,
    ),
    r'role': PropertySchema(
      id: 2,
      name: r'role',
      type: IsarType.string,
    ),
    r'sets': PropertySchema(
      id: 3,
      name: r'sets',
      type: IsarType.long,
    ),
    r'versionAExerciseExternalId': PropertySchema(
      id: 4,
      name: r'versionAExerciseExternalId',
      type: IsarType.string,
    ),
    r'versionBExerciseExternalId': PropertySchema(
      id: 5,
      name: r'versionBExerciseExternalId',
      type: IsarType.string,
    )
  },
  estimateSize: _workoutBlockEstimateSize,
  serialize: _workoutBlockSerialize,
  deserialize: _workoutBlockDeserialize,
  deserializeProp: _workoutBlockDeserializeProp,
);

int _workoutBlockEstimateSize(
  WorkoutBlock object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.reps.length * 3;
  bytesCount += 3 + object.role.length * 3;
  bytesCount += 3 + object.versionAExerciseExternalId.length * 3;
  bytesCount += 3 + object.versionBExerciseExternalId.length * 3;
  return bytesCount;
}

void _workoutBlockSerialize(
  WorkoutBlock object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.reps);
  writer.writeLong(offsets[1], object.restSec);
  writer.writeString(offsets[2], object.role);
  writer.writeLong(offsets[3], object.sets);
  writer.writeString(offsets[4], object.versionAExerciseExternalId);
  writer.writeString(offsets[5], object.versionBExerciseExternalId);
}

WorkoutBlock _workoutBlockDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WorkoutBlock();
  object.reps = reader.readString(offsets[0]);
  object.restSec = reader.readLong(offsets[1]);
  object.role = reader.readString(offsets[2]);
  object.sets = reader.readLong(offsets[3]);
  object.versionAExerciseExternalId = reader.readString(offsets[4]);
  object.versionBExerciseExternalId = reader.readString(offsets[5]);
  return object;
}

P _workoutBlockDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension WorkoutBlockQueryFilter
    on QueryBuilder<WorkoutBlock, WorkoutBlock, QFilterCondition> {
  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      repsGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      repsStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'reps',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> repsMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'reps',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      repsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reps',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      repsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'reps',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      restSecEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'restSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      restSecGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'restSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      restSecLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'restSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      restSecBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'restSec',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      roleGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'role',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      roleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'role',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> roleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'role',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      roleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'role',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      roleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'role',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> setsEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sets',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      setsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sets',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> setsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sets',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition> setsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sets',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'versionAExerciseExternalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'versionAExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'versionAExerciseExternalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versionAExerciseExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionAExerciseExternalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'versionAExerciseExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'versionBExerciseExternalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'versionBExerciseExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'versionBExerciseExternalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'versionBExerciseExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutBlock, WorkoutBlock, QAfterFilterCondition>
      versionBExerciseExternalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'versionBExerciseExternalId',
        value: '',
      ));
    });
  }
}

extension WorkoutBlockQueryObject
    on QueryBuilder<WorkoutBlock, WorkoutBlock, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const WarmupStepSchema = Schema(
  name: r'WarmupStep',
  id: -2131458176359413,
  properties: {
    r'durationSec': PropertySchema(
      id: 0,
      name: r'durationSec',
      type: IsarType.long,
    ),
    r'name': PropertySchema(
      id: 1,
      name: r'name',
      type: IsarType.string,
    ),
    r'purpose': PropertySchema(
      id: 2,
      name: r'purpose',
      type: IsarType.string,
    )
  },
  estimateSize: _warmupStepEstimateSize,
  serialize: _warmupStepSerialize,
  deserialize: _warmupStepDeserialize,
  deserializeProp: _warmupStepDeserializeProp,
);

int _warmupStepEstimateSize(
  WarmupStep object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.name.length * 3;
  bytesCount += 3 + object.purpose.length * 3;
  return bytesCount;
}

void _warmupStepSerialize(
  WarmupStep object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.durationSec);
  writer.writeString(offsets[1], object.name);
  writer.writeString(offsets[2], object.purpose);
}

WarmupStep _warmupStepDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WarmupStep();
  object.durationSec = reader.readLong(offsets[0]);
  object.name = reader.readString(offsets[1]);
  object.purpose = reader.readString(offsets[2]);
  return object;
}

P _warmupStepDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension WarmupStepQueryFilter
    on QueryBuilder<WarmupStep, WarmupStep, QFilterCondition> {
  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      durationSecEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'durationSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      durationSecGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'durationSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      durationSecLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'durationSec',
        value: value,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      durationSecBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'durationSec',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      purposeGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'purpose',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'purpose',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'purpose',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition> purposeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'purpose',
        value: '',
      ));
    });
  }

  QueryBuilder<WarmupStep, WarmupStep, QAfterFilterCondition>
      purposeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'purpose',
        value: '',
      ));
    });
  }
}

extension WarmupStepQueryObject
    on QueryBuilder<WarmupStep, WarmupStep, QFilterCondition> {}
