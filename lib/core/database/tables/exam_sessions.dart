// 模拟考试会话表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';

class ExamSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get examType => text()(); // morning / afternoon
  IntColumn get year => integer().nullable()();
  IntColumn get totalQuestions => integer()();
  IntColumn get correctCount => integer().withDefault(const Constant(0))();
  IntColumn get totalTimeSpent => integer().withDefault(const Constant(0))(); // 秒
  IntColumn get timeLimit => integer()(); // 秒
  TextColumn get status => text().withDefault(const Constant('ongoing'))(); // ongoing / completed / abandoned
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get completedAt => dateTime().nullable()();
}
