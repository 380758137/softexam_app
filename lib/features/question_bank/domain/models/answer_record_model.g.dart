// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'answer_record_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnswerRecordModelImpl _$$AnswerRecordModelImplFromJson(
  Map<String, dynamic> json,
) => _$AnswerRecordModelImpl(
  id: (json['id'] as num?)?.toInt(),
  questionId: (json['questionId'] as num).toInt(),
  userAnswer: json['userAnswer'] as String,
  isCorrect: json['isCorrect'] as bool,
  timeSpent: (json['timeSpent'] as num?)?.toInt() ?? 0,
  source: json['source'] as String,
  examSessionId: (json['examSessionId'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$AnswerRecordModelImplToJson(
  _$AnswerRecordModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'questionId': instance.questionId,
  'userAnswer': instance.userAnswer,
  'isCorrect': instance.isCorrect,
  'timeSpent': instance.timeSpent,
  'source': instance.source,
  'examSessionId': instance.examSessionId,
  'createdAt': instance.createdAt?.toIso8601String(),
};
