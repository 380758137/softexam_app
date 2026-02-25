// 考试会话数据访问对象
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/exam_sessions.dart';

part 'exam_session_dao.g.dart';

@DriftAccessor(tables: [ExamSessions])
class ExamSessionDao extends DatabaseAccessor<AppDatabase>
    with _$ExamSessionDaoMixin {
  ExamSessionDao(super.db);

  /// 创建考试会话
  Future<int> createSession(ExamSessionsCompanion session) {
    return into(examSessions).insert(session);
  }

  /// 获取考试会话
  Future<ExamSession?> getSession(int id) {
    return (select(examSessions)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// 更新考试会话
  Future<bool> updateSession(ExamSessionsCompanion session) {
    return update(examSessions).replace(ExamSession(
      id: session.id.value,
      examType: session.examType.value,
      year: session.year.value,
      totalQuestions: session.totalQuestions.value,
      correctCount: session.correctCount.value,
      totalTimeSpent: session.totalTimeSpent.value,
      timeLimit: session.timeLimit.value,
      status: session.status.value,
      startedAt: session.startedAt.value,
      completedAt: session.completedAt.value,
    ));
  }

  /// 完成考试
  Future<void> completeSession(int id, int correctCount, int totalTimeSpent) {
    return (update(examSessions)..where((t) => t.id.equals(id))).write(
      ExamSessionsCompanion(
        correctCount: Value(correctCount),
        totalTimeSpent: Value(totalTimeSpent),
        status: const Value('completed'),
        completedAt: Value(DateTime.now()),
      ),
    );
  }

  /// 放弃考试
  Future<void> abandonSession(int id) {
    return (update(examSessions)..where((t) => t.id.equals(id))).write(
      ExamSessionsCompanion(
        status: const Value('abandoned'),
        completedAt: Value(DateTime.now()),
      ),
    );
  }

  /// 获取历史考试列表
  Future<List<ExamSession>> getCompletedSessions() {
    return (select(examSessions)
          ..where((t) => t.status.equals('completed'))
          ..orderBy([(t) => OrderingTerm.desc(t.completedAt)]))
        .get();
  }

  /// 获取最近一次考试
  Future<ExamSession?> getLatestSession() {
    return (select(examSessions)
          ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
          ..limit(1))
        .getSingleOrNull();
  }
}
