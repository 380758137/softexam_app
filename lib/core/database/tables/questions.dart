// 题目表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';

class Questions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()(); // choice / case
  TextColumn get subject => text().withDefault(const Constant('software_designer'))();
  TextColumn get session => text()(); // morning / afternoon
  IntColumn get year => integer()();
  IntColumn get month => integer().withDefault(const Constant(5))();
  IntColumn get questionNumber => integer()();
  TextColumn get tags => text().withDefault(const Constant('[]'))(); // JSON 数组
  TextColumn get content => text()(); // Markdown
  TextColumn get options => text().nullable()(); // JSON: {"A":"...","B":"..."}
  TextColumn get answer => text()();
  TextColumn get explanation => text().nullable()();
  IntColumn get difficulty => integer().withDefault(const Constant(3))();
  IntColumn get dataVersion => integer().withDefault(const Constant(1))();
}
