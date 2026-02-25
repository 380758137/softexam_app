// 考试会话状态模型
// @author liusheng
// @date 2026-02-25
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../question_bank/domain/models/question_model.dart';

part 'exam_state.freezed.dart';

@freezed
class ExamState with _$ExamState {
  const factory ExamState({
    required int sessionId,
    required List<QuestionModel> questions,
    required int currentIndex,
    required Map<int, String> userAnswers,
    required int timeLimit,
    required int remainingSeconds,
    @Default({}) Map<int, bool> markedQuestions,
    @Default(false) bool isSubmitted,
  }) = _ExamState;
}

@freezed
class ExamResultData with _$ExamResultData {
  const factory ExamResultData({
    required int sessionId,
    required int totalQuestions,
    required int correctCount,
    required int totalTimeSpent,
    required int timeLimit,
    required double accuracy,
    required String examType,
    int? year,
    required DateTime completedAt,
  }) = _ExamResultData;
}
