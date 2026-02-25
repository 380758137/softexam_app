// 练习会话状态模型
// @author liusheng
// @date 2026-02-25
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../question_bank/domain/models/question_model.dart';

part 'practice_state.freezed.dart';

@freezed
class PracticeState with _$PracticeState {
  const factory PracticeState({
    required List<QuestionModel> questions,
    required int currentIndex,
    required Map<int, String> userAnswers,
    required Map<int, bool> answerResults,
    required int startTime,
    required String mode,
    @Default(false) bool showExplanation,
    @Default(false) bool isCompleted,
  }) = _PracticeState;
}

@freezed
class PracticeConfig with _$PracticeConfig {
  const factory PracticeConfig({
    @Default('morning') String session,
    @Default('sequential') String mode,
    int? year,
    String? tag,
    @Default(20) int questionCount,
  }) = _PracticeConfig;
}
