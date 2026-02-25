// 答题记录模型
// @author liusheng
// @date 2026-02-25
import 'package:freezed_annotation/freezed_annotation.dart';

part 'answer_record_model.freezed.dart';
part 'answer_record_model.g.dart';

@freezed
class AnswerRecordModel with _$AnswerRecordModel {
  const factory AnswerRecordModel({
    int? id,
    required int questionId,
    required String userAnswer,
    required bool isCorrect,
    @Default(0) int timeSpent,
    required String source,
    int? examSessionId,
    DateTime? createdAt,
  }) = _AnswerRecordModel;

  factory AnswerRecordModel.fromJson(Map<String, dynamic> json) =>
      _$AnswerRecordModelFromJson(json);
}
