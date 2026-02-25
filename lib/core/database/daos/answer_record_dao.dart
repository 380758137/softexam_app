// 答题记录数据访问对象
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/answer_records.dart';
import '../tables/questions.dart';
import '../tables/exam_sessions.dart';

part 'answer_record_dao.g.dart';

@DriftAccessor(tables: [AnswerRecords, Questions, ExamSessions])
class AnswerRecordDao extends DatabaseAccessor<AppDatabase>
    with _$AnswerRecordDaoMixin {
  AnswerRecordDao(super.db);

  /// 保存答题记录
  Future<int> insertRecord(AnswerRecordsCompanion record) {
    return into(answerRecords).insert(record);
  }

  /// 获取某题的答题历史
  Future<List<AnswerRecord>> getRecordsByQuestion(int questionId) {
    return (select(answerRecords)
          ..where((t) => t.questionId.equals(questionId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  /// 获取错题ID列表
  Future<List<int>> getWrongQuestionIds() async {
    // 找出最近一次做错的题目（且最近一次不是做对的）
    final query = customSelect(
      'SELECT DISTINCT question_id FROM answer_records ar1 '
      'WHERE is_correct = 0 AND NOT EXISTS ('
      '  SELECT 1 FROM answer_records ar2 '
      '  WHERE ar2.question_id = ar1.question_id '
      '  AND ar2.created_at > ar1.created_at '
      '  AND ar2.is_correct = 1'
      ') ORDER BY ar1.created_at DESC',
      readsFrom: {answerRecords},
    );
    final rows = await query.get();
    return rows.map((row) => row.read<int>('question_id')).toList();
  }

  /// 获取今日答题数
  Future<int> getTodayAnswerCount() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final query = selectOnly(answerRecords)
      ..addColumns([answerRecords.id.count()])
      ..where(answerRecords.createdAt.isBiggerOrEqualValue(today));
    return query.map((row) => row.read(answerRecords.id.count())!).getSingle();
  }

  /// 获取今日正确率
  Future<double> getTodayAccuracy() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final total = await (selectOnly(answerRecords)
          ..addColumns([answerRecords.id.count()])
          ..where(answerRecords.createdAt.isBiggerOrEqualValue(today)))
        .map((row) => row.read(answerRecords.id.count())!)
        .getSingle();
    if (total == 0) return 0.0;
    final correct = await (selectOnly(answerRecords)
          ..addColumns([answerRecords.id.count()])
          ..where(answerRecords.createdAt.isBiggerOrEqualValue(today) &
              answerRecords.isCorrect.equals(true)))
        .map((row) => row.read(answerRecords.id.count())!)
        .getSingle();
    return correct / total;
  }

  /// 获取最近 N 天每天的答题统计
  Future<List<DailyStats>> getDailyStats(int days) async {
    final result = <DailyStats>[];
    final now = DateTime.now();
    for (var i = days - 1; i >= 0; i--) {
      final date = DateTime(now.year, now.month, now.day - i);
      final nextDate = date.add(const Duration(days: 1));

      final total = await (selectOnly(answerRecords)
            ..addColumns([answerRecords.id.count()])
            ..where(answerRecords.createdAt.isBiggerOrEqualValue(date) &
                answerRecords.createdAt.isSmallerThanValue(nextDate)))
          .map((row) => row.read(answerRecords.id.count())!)
          .getSingle();

      final correct = await (selectOnly(answerRecords)
            ..addColumns([answerRecords.id.count()])
            ..where(answerRecords.createdAt.isBiggerOrEqualValue(date) &
                answerRecords.createdAt.isSmallerThanValue(nextDate) &
                answerRecords.isCorrect.equals(true)))
          .map((row) => row.read(answerRecords.id.count())!)
          .getSingle();

      result.add(DailyStats(date: date, total: total, correct: correct));
    }
    return result;
  }

  /// 获取某场考试的答题记录
  Future<List<AnswerRecord>> getExamRecords(int examSessionId) {
    return (select(answerRecords)
          ..where((t) => t.examSessionId.equals(examSessionId))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
  }
}

/// 每日统计数据
class DailyStats {
  final DateTime date;
  final int total;
  final int correct;

  const DailyStats({
    required this.date,
    required this.total,
    required this.correct,
  });

  double get accuracy => total > 0 ? correct / total : 0.0;
}
