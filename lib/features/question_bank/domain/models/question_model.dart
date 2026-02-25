// 题目领域模型（Freezed 联合类型）
// @author liusheng
// @date 2026-02-25
import 'package:freezed_annotation/freezed_annotation.dart';

part 'question_model.freezed.dart';
part 'question_model.g.dart';

@freezed
class QuestionModel with _$QuestionModel {
  /// 选择题
  const factory QuestionModel.choice({
    required int id,
    required String subject,
    required String session,
    required int year,
    required int month,
    required int questionNumber,
    required List<String> tags,
    required String content,
    required Map<String, String> options,
    required String answer,
    String? explanation,
    @Default(3) int difficulty,
  }) = ChoiceQuestion;

  /// 案例分析题
  const factory QuestionModel.caseAnalysis({
    required int id,
    required String subject,
    required String session,
    required int year,
    required int month,
    required int questionNumber,
    required List<String> tags,
    required String content,
    required String answer,
    String? explanation,
    @Default(3) int difficulty,
    @Default([]) List<SubQuestion> subQuestions,
  }) = CaseAnalysisQuestion;

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);
}

@freezed
class SubQuestion with _$SubQuestion {
  const factory SubQuestion({
    required int subNumber,
    required String content,
    required String answer,
    @Default(0) int score,
  }) = _SubQuestion;

  factory SubQuestion.fromJson(Map<String, dynamic> json) =>
      _$SubQuestionFromJson(json);
}
