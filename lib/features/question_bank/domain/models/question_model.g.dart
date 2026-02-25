// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChoiceQuestionImpl _$$ChoiceQuestionImplFromJson(Map<String, dynamic> json) =>
    _$ChoiceQuestionImpl(
      id: (json['id'] as num).toInt(),
      subject: json['subject'] as String,
      session: json['session'] as String,
      year: (json['year'] as num).toInt(),
      month: (json['month'] as num).toInt(),
      questionNumber: (json['questionNumber'] as num).toInt(),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      content: json['content'] as String,
      options: Map<String, String>.from(json['options'] as Map),
      answer: json['answer'] as String,
      explanation: json['explanation'] as String?,
      difficulty: (json['difficulty'] as num?)?.toInt() ?? 3,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$$ChoiceQuestionImplToJson(
  _$ChoiceQuestionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'subject': instance.subject,
  'session': instance.session,
  'year': instance.year,
  'month': instance.month,
  'questionNumber': instance.questionNumber,
  'tags': instance.tags,
  'content': instance.content,
  'options': instance.options,
  'answer': instance.answer,
  'explanation': instance.explanation,
  'difficulty': instance.difficulty,
  'runtimeType': instance.$type,
};

_$CaseAnalysisQuestionImpl _$$CaseAnalysisQuestionImplFromJson(
  Map<String, dynamic> json,
) => _$CaseAnalysisQuestionImpl(
  id: (json['id'] as num).toInt(),
  subject: json['subject'] as String,
  session: json['session'] as String,
  year: (json['year'] as num).toInt(),
  month: (json['month'] as num).toInt(),
  questionNumber: (json['questionNumber'] as num).toInt(),
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
  content: json['content'] as String,
  answer: json['answer'] as String,
  explanation: json['explanation'] as String?,
  difficulty: (json['difficulty'] as num?)?.toInt() ?? 3,
  subQuestions:
      (json['subQuestions'] as List<dynamic>?)
          ?.map((e) => SubQuestion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$CaseAnalysisQuestionImplToJson(
  _$CaseAnalysisQuestionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'subject': instance.subject,
  'session': instance.session,
  'year': instance.year,
  'month': instance.month,
  'questionNumber': instance.questionNumber,
  'tags': instance.tags,
  'content': instance.content,
  'answer': instance.answer,
  'explanation': instance.explanation,
  'difficulty': instance.difficulty,
  'subQuestions': instance.subQuestions,
  'runtimeType': instance.$type,
};

_$SubQuestionImpl _$$SubQuestionImplFromJson(Map<String, dynamic> json) =>
    _$SubQuestionImpl(
      subNumber: (json['subNumber'] as num).toInt(),
      content: json['content'] as String,
      answer: json['answer'] as String,
      score: (json['score'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$SubQuestionImplToJson(_$SubQuestionImpl instance) =>
    <String, dynamic>{
      'subNumber': instance.subNumber,
      'content': instance.content,
      'answer': instance.answer,
      'score': instance.score,
    };
