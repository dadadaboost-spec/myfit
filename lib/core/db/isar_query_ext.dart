// ignore_for_file: invalid_use_of_protected_member
import 'package:isar_community/isar.dart';

/// Мост над инвариантной дженерик-системой Isar v3:
/// разрешает вызывать findAll/findFirst прямо на `.where()` (QWhere),
/// `.filter()` (QFilterCondition) и других промежуточных состояниях.
///
/// Технически все они через `implements` уже являются QQueryOperations,
/// но Dart с invariant-дженериками не пускает эту цепочку без явной точки.
extension QueryBuilderAnyOps<OBJ, R, S> on QueryBuilder<OBJ, R, S> {
  Query<R> buildQ() => (this as QueryBuilder<OBJ, R, QQueryOperations>).build();

  Future<List<R>>  findAllAny()    => buildQ().findAll();
  List<R>          findAllAnySync()=> buildQ().findAllSync();
  Future<R?>       findFirstAny()  => buildQ().findFirst();
  R?               findFirstAnySync()=> buildQ().findFirstSync();
  Future<int>      countAny()      => buildQ().count();
}
