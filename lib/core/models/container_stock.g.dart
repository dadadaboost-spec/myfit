// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'container_stock.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetContainerStockCollection on Isar {
  IsarCollection<ContainerStock> get containerStocks => this.collection();
}

const ContainerStockSchema = CollectionSchema(
  name: r'ContainerStock',
  id: 1099577990081934,
  properties: {
    r'blockExternalId': PropertySchema(
      id: 0,
      name: r'blockExternalId',
      type: IsarType.string,
    ),
    r'expiresAt': PropertySchema(
      id: 1,
      name: r'expiresAt',
      type: IsarType.dateTime,
    ),
    r'label': PropertySchema(
      id: 2,
      name: r'label',
      type: IsarType.string,
    ),
    r'preparedDate': PropertySchema(
      id: 3,
      name: r'preparedDate',
      type: IsarType.dateTime,
    ),
    r'recipeExternalId': PropertySchema(
      id: 4,
      name: r'recipeExternalId',
      type: IsarType.string,
    ),
    r'remainingCount': PropertySchema(
      id: 5,
      name: r'remainingCount',
      type: IsarType.long,
    ),
    r'slot': PropertySchema(
      id: 6,
      name: r'slot',
      type: IsarType.string,
    ),
    r'totalCount': PropertySchema(
      id: 7,
      name: r'totalCount',
      type: IsarType.long,
    )
  },
  estimateSize: _containerStockEstimateSize,
  serialize: _containerStockSerialize,
  deserialize: _containerStockDeserialize,
  deserializeProp: _containerStockDeserializeProp,
  idName: r'id',
  indexes: {
    r'blockExternalId': IndexSchema(
      id: 6425945780415768,
      name: r'blockExternalId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'blockExternalId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _containerStockGetId,
  getLinks: _containerStockGetLinks,
  attach: _containerStockAttach,
  version: '3.3.2',
);

int _containerStockEstimateSize(
  ContainerStock object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.blockExternalId.length * 3;
  bytesCount += 3 + object.label.length * 3;
  {
    final value = object.recipeExternalId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.slot.length * 3;
  return bytesCount;
}

void _containerStockSerialize(
  ContainerStock object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.blockExternalId);
  writer.writeDateTime(offsets[1], object.expiresAt);
  writer.writeString(offsets[2], object.label);
  writer.writeDateTime(offsets[3], object.preparedDate);
  writer.writeString(offsets[4], object.recipeExternalId);
  writer.writeLong(offsets[5], object.remainingCount);
  writer.writeString(offsets[6], object.slot);
  writer.writeLong(offsets[7], object.totalCount);
}

ContainerStock _containerStockDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ContainerStock();
  object.blockExternalId = reader.readString(offsets[0]);
  object.expiresAt = reader.readDateTimeOrNull(offsets[1]);
  object.id = id;
  object.label = reader.readString(offsets[2]);
  object.preparedDate = reader.readDateTime(offsets[3]);
  object.recipeExternalId = reader.readStringOrNull(offsets[4]);
  object.remainingCount = reader.readLong(offsets[5]);
  object.slot = reader.readString(offsets[6]);
  object.totalCount = reader.readLong(offsets[7]);
  return object;
}

P _containerStockDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readLong(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _containerStockGetId(ContainerStock object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _containerStockGetLinks(ContainerStock object) {
  return [];
}

void _containerStockAttach(
    IsarCollection<dynamic> col, Id id, ContainerStock object) {
  object.id = id;
}

extension ContainerStockQueryWhereSort
    on QueryBuilder<ContainerStock, ContainerStock, QWhere> {
  QueryBuilder<ContainerStock, ContainerStock, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ContainerStockQueryWhere
    on QueryBuilder<ContainerStock, ContainerStock, QWhereClause> {
  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause> idBetween(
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

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause>
      blockExternalIdEqualTo(String blockExternalId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'blockExternalId',
        value: [blockExternalId],
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterWhereClause>
      blockExternalIdNotEqualTo(String blockExternalId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'blockExternalId',
              lower: [],
              upper: [blockExternalId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'blockExternalId',
              lower: [blockExternalId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'blockExternalId',
              lower: [blockExternalId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'blockExternalId',
              lower: [],
              upper: [blockExternalId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension ContainerStockQueryFilter
    on QueryBuilder<ContainerStock, ContainerStock, QFilterCondition> {
  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'blockExternalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'blockExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'blockExternalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'blockExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      blockExternalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'blockExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'expiresAt',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'expiresAt',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'expiresAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'expiresAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'expiresAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      expiresAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'expiresAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      idGreaterThan(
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

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      idLessThan(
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

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition> idBetween(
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

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'label',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'label',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'label',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'label',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      labelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'label',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      preparedDateEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'preparedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      preparedDateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'preparedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      preparedDateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'preparedDate',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      preparedDateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'preparedDate',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'recipeExternalId',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'recipeExternalId',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'recipeExternalId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'recipeExternalId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'recipeExternalId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'recipeExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      recipeExternalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'recipeExternalId',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      remainingCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'remainingCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      remainingCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'remainingCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      remainingCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'remainingCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      remainingCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'remainingCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'slot',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'slot',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'slot',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'slot',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      slotIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'slot',
        value: '',
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      totalCountEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'totalCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      totalCountGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'totalCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      totalCountLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'totalCount',
        value: value,
      ));
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterFilterCondition>
      totalCountBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'totalCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ContainerStockQueryObject
    on QueryBuilder<ContainerStock, ContainerStock, QFilterCondition> {}

extension ContainerStockQueryLinks
    on QueryBuilder<ContainerStock, ContainerStock, QFilterCondition> {}

extension ContainerStockQuerySortBy
    on QueryBuilder<ContainerStock, ContainerStock, QSortBy> {
  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByBlockExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blockExternalId', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByBlockExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blockExternalId', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> sortByExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'expiresAt', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'expiresAt', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> sortByLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> sortByLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByPreparedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'preparedDate', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByPreparedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'preparedDate', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByRecipeExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipeExternalId', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByRecipeExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipeExternalId', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByRemainingCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingCount', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByRemainingCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingCount', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> sortBySlot() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'slot', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> sortBySlotDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'slot', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByTotalCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCount', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      sortByTotalCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCount', Sort.desc);
    });
  }
}

extension ContainerStockQuerySortThenBy
    on QueryBuilder<ContainerStock, ContainerStock, QSortThenBy> {
  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByBlockExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blockExternalId', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByBlockExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blockExternalId', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenByExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'expiresAt', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByExpiresAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'expiresAt', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenByLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenByLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'label', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByPreparedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'preparedDate', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByPreparedDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'preparedDate', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByRecipeExternalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipeExternalId', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByRecipeExternalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'recipeExternalId', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByRemainingCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingCount', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByRemainingCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'remainingCount', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenBySlot() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'slot', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy> thenBySlotDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'slot', Sort.desc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByTotalCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCount', Sort.asc);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QAfterSortBy>
      thenByTotalCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'totalCount', Sort.desc);
    });
  }
}

extension ContainerStockQueryWhereDistinct
    on QueryBuilder<ContainerStock, ContainerStock, QDistinct> {
  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByBlockExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'blockExternalId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByExpiresAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'expiresAt');
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct> distinctByLabel(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'label', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByPreparedDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'preparedDate');
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByRecipeExternalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'recipeExternalId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByRemainingCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'remainingCount');
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct> distinctBySlot(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'slot', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ContainerStock, ContainerStock, QDistinct>
      distinctByTotalCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'totalCount');
    });
  }
}

extension ContainerStockQueryProperty
    on QueryBuilder<ContainerStock, ContainerStock, QQueryProperty> {
  QueryBuilder<ContainerStock, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ContainerStock, String, QQueryOperations>
      blockExternalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'blockExternalId');
    });
  }

  QueryBuilder<ContainerStock, DateTime?, QQueryOperations>
      expiresAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'expiresAt');
    });
  }

  QueryBuilder<ContainerStock, String, QQueryOperations> labelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'label');
    });
  }

  QueryBuilder<ContainerStock, DateTime, QQueryOperations>
      preparedDateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'preparedDate');
    });
  }

  QueryBuilder<ContainerStock, String?, QQueryOperations>
      recipeExternalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'recipeExternalId');
    });
  }

  QueryBuilder<ContainerStock, int, QQueryOperations> remainingCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'remainingCount');
    });
  }

  QueryBuilder<ContainerStock, String, QQueryOperations> slotProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'slot');
    });
  }

  QueryBuilder<ContainerStock, int, QQueryOperations> totalCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'totalCount');
    });
  }
}
