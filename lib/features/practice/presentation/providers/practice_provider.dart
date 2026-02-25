// 练习状态管理 Provider
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../question_bank/presentation/providers/question_providers.dart';
import '../../../question_bank/domain/models/question_model.dart';
import '../../../question_bank/domain/models/answer_record_model.dart';
import '../../domain/practice_state.dart';

final practiceProvider =
    StateNotifierProvider.autoDispose<PracticeNotifier, AsyncValue<PracticeState>>(
        (ref) {
  return PracticeNotifier(ref);
});

class PracticeNotifier extends StateNotifier<AsyncValue<PracticeState>> {
  final Ref _ref;

  PracticeNotifier(this._ref) : super(const AsyncValue.loading());

  /// 初始化练习
  Future<void> init(List<int> questionIds, String mode) async {
    state = const AsyncValue.loading();
    try {
      final repo = _ref.read(questionRepositoryProvider);
      final questions = <QuestionModel>[];
      for (final id in questionIds) {
        final q = await repo.getQuestionById(id);
        if (q != null) questions.add(q);
      }
      if (questions.isEmpty) {
        state = AsyncValue.error('没有找到题目', StackTrace.current);
        return;
      }
      state = AsyncValue.data(PracticeState(
        questions: questions,
        currentIndex: 0,
        userAnswers: {},
        answerResults: {},
        startTime: DateTime.now().millisecondsSinceEpoch,
        mode: mode,
      ));
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// 选择答案
  void selectAnswer(String answer) {
    final current = state.valueOrNull;
    if (current == null || current.isCompleted) return;

    final question = current.questions[current.currentIndex];
    final isCorrect = answer == question.answer;

    final newAnswers = Map<int, String>.from(current.userAnswers);
    newAnswers[question.id] = answer;

    final newResults = Map<int, bool>.from(current.answerResults);
    newResults[question.id] = isCorrect;

    state = AsyncValue.data(current.copyWith(
      userAnswers: newAnswers,
      answerResults: newResults,
      showExplanation: true,
    ));

    // 保存答题记录
    _saveRecord(question.id, answer, isCorrect);
  }

  /// 下一题
  void nextQuestion() {
    final current = state.valueOrNull;
    if (current == null) return;

    if (current.currentIndex < current.questions.length - 1) {
      state = AsyncValue.data(current.copyWith(
        currentIndex: current.currentIndex + 1,
        showExplanation: false,
      ));
    } else {
      state = AsyncValue.data(current.copyWith(isCompleted: true));
    }
  }

  /// 上一题
  void previousQuestion() {
    final current = state.valueOrNull;
    if (current == null || current.currentIndex <= 0) return;

    state = AsyncValue.data(current.copyWith(
      currentIndex: current.currentIndex - 1,
      showExplanation: current.userAnswers.containsKey(
        current.questions[current.currentIndex - 1].id,
      ),
    ));
  }

  /// 跳转到指定题目
  void goToQuestion(int index) {
    final current = state.valueOrNull;
    if (current == null || index < 0 || index >= current.questions.length) return;

    final question = current.questions[index];
    state = AsyncValue.data(current.copyWith(
      currentIndex: index,
      showExplanation: current.userAnswers.containsKey(question.id),
    ));
  }

  /// 获取结果统计
  ({int correct, int total, int timeSpent}) getResults() {
    final current = state.valueOrNull;
    if (current == null) return (correct: 0, total: 0, timeSpent: 0);

    final correct = current.answerResults.values.where((v) => v).length;
    final elapsed =
        (DateTime.now().millisecondsSinceEpoch - current.startTime) ~/ 1000;
    return (correct: correct, total: current.questions.length, timeSpent: elapsed);
  }

  Future<void> _saveRecord(int questionId, String answer, bool isCorrect) async {
    try {
      final repo = _ref.read(questionRepositoryProvider);
      await repo.saveAnswerRecord(AnswerRecordModel(
        questionId: questionId,
        userAnswer: answer,
        isCorrect: isCorrect,
        source: AppConstants.sourcePractice,
      ));
    } catch (_) {
      // 静默处理保存失败
    }
  }
}
