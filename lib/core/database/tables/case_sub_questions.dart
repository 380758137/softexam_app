// 案例分析子题表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import 'questions.dart';

class CaseSubQuestions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get parentQuestionId => integer().references(Questions, #id)();
  IntColumn get subNumber => integer()();
  TextColumn get content => text()();
  TextColumn get answer => text()();
  IntColumn get score => integer().withDefault(const Constant(0))();
}
