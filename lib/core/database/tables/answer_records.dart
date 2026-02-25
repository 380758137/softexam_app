// 答题记录表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import 'questions.dart';
import 'exam_sessions.dart';

class AnswerRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get questionId => integer().references(Questions, #id)();
  TextColumn get userAnswer => text()();
  BoolColumn get isCorrect => boolean()();
  IntColumn get timeSpent => integer().withDefault(const Constant(0))(); // 秒
  TextColumn get source => text()(); // practice / exam
  IntColumn get examSessionId => integer().nullable().references(ExamSessions, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
