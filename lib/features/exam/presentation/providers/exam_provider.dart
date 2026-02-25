// 考试状态管理 Provider
// @author liusheng
// @date 2026-02-25
import 'dart:async';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/exam_session_dao.dart';
import '../../../../core/database/daos/answer_record_dao.dart';
import '../../../../core/database/app_database.dart';
import '../../../question_bank/presentation/providers/question_providers.dart';
import '../../../question_bank/domain/models/question_model.dart';
import '../../domain/exam_state.dart';

final examProvider =
    StateNotifierProvider.autoDispose<ExamNotifier, AsyncValue<ExamState>>(
        (ref) {
  return ExamNotifier(ref);
});

class ExamNotifier extends StateNotifier<AsyncValue<ExamState>> {
  final Ref _ref;
  Timer? _timer;

  ExamNotifier(this._ref) : super(const AsyncValue.loading());

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// 初始化考试
  Future<void> init(int sessionId, List<int> questionIds, int timeLimit) async {
    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(questionRepositoryProvider);
      final questions = <QuestionModel>[];
      for (final id in questionIds) {
        final q = await repo.getQuestionById(id);
        if (q != null) questions.add(q);
      }

      state = AsyncValue.data(ExamState(
        sessionId: sessionId,
        questions: questions,
        currentIndex: 0,
        userAnswers: {},
        timeLimit: timeLimit,
        remainingSeconds: timeLimit,
      ));

      _startTimer();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final current = state.valueOrNull;
      if (current == null || current.isSubmitted) {
        timer.cancel();
        return;
      }
      if (current.remainingSeconds <= 0) {
        timer.cancel();
        submitExam();
        return;
      }
      state = AsyncValue.data(
        current.copyWith(remainingSeconds: current.remainingSeconds - 1),
      );
    });
  }

  /// 选择答案
  void selectAnswer(int questionId, String answer) {
    final current = state.valueOrNull;
    if (current == null || current.isSubmitted) return;

    final newAnswers = Map<int, String>.from(current.userAnswers);
    newAnswers[questionId] = answer;

    state = AsyncValue.data(current.copyWith(userAnswers: newAnswers));
  }

  /// 标记/取消标记题目
  void toggleMark(int questionId) {
    final current = state.valueOrNull;
    if (current == null) return;

    final newMarked = Map<int, bool>.from(current.markedQuestions);
    newMarked[questionId] = !(newMarked[questionId] ?? false);

    state = AsyncValue.data(current.copyWith(markedQuestions: newMarked));
  }

  /// 跳转题目
  void goToQuestion(int index) {
    final current = state.valueOrNull;
    if (current == null || index < 0 || index >= current.questions.length) return;
    state = AsyncValue.data(current.copyWith(currentIndex: index));
  }

  /// 下一题
  void nextQuestion() {
    final current = state.valueOrNull;
    if (current == null || current.currentIndex >= current.questions.length - 1) return;
    state = AsyncValue.data(current.copyWith(currentIndex: current.currentIndex + 1));
  }

  /// 上一题
  void previousQuestion() {
    final current = state.valueOrNull;
    if (current == null || current.currentIndex <= 0) return;
    state = AsyncValue.data(current.copyWith(currentIndex: current.currentIndex - 1));
  }

  /// 交卷
  Future<void> submitExam() async {
    _timer?.cancel();
    final current = state.valueOrNull;
    if (current == null) return;

    state = AsyncValue.data(current.copyWith(isSubmitted: true));

    final db = _ref.read(databaseProvider);
    final answerRecordDao = AnswerRecordDao(db);
    final examSessionDao = ExamSessionDao(db);

    int correctCount = 0;
    for (final q in current.questions) {
      final userAnswer = current.userAnswers[q.id] ?? '';
      final isCorrect = userAnswer == q.answer;
      if (isCorrect) correctCount++;

      await answerRecordDao.insertRecord(
        AnswerRecordsCompanion.insert(
          questionId: q.id,
          userAnswer: userAnswer,
          isCorrect: isCorrect,
          source: AppConstants.sourceExam,
          examSessionId: Value(current.sessionId),
        ),
      );
    }

    final timeSpent = current.timeLimit - current.remainingSeconds;
    await examSessionDao.completeSession(
      current.sessionId,
      correctCount,
      timeSpent,
    );
  }

  /// 获取未答题数量
  int getUnansweredCount() {
    final current = state.valueOrNull;
    if (current == null) return 0;
    return current.questions.length - current.userAnswers.length;
  }
}
