// 收藏表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import 'questions.dart';

class Favorites extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get questionId => integer().references(Questions, #id)();
  TextColumn get groupName => text().withDefault(const Constant('默认'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
        {questionId, groupName},
      ];
}
