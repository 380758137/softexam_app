// 统计 Providers
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/answer_record_dao.dart';
import '../../../../core/database/daos/exam_session_dao.dart';
import '../../../../core/database/app_database.dart';

final answerRecordDaoProvider = Provider<AnswerRecordDao>((ref) {
  final db = ref.watch(databaseProvider);
  return AnswerRecordDao(db);
});

final examSessionDaoProvider = Provider<ExamSessionDao>((ref) {
  final db = ref.watch(databaseProvider);
  return ExamSessionDao(db);
});

final todayAnswerCountProvider = FutureProvider<int>((ref) {
  final dao = ref.watch(answerRecordDaoProvider);
  return dao.getTodayAnswerCount();
});

final todayAccuracyProvider = FutureProvider<double>((ref) {
  final dao = ref.watch(answerRecordDaoProvider);
  return dao.getTodayAccuracy();
});

final dailyStatsProvider =
    FutureProvider.family<List<DailyStats>, int>((ref, days) {
  final dao = ref.watch(answerRecordDaoProvider);
  return dao.getDailyStats(days);
});

final completedExamsProvider = FutureProvider<List<ExamSession>>((ref) {
  final dao = ref.watch(examSessionDaoProvider);
  return dao.getCompletedSessions();
});
