// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'answer_record_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AnswerRecordModel _$AnswerRecordModelFromJson(Map<String, dynamic> json) {
  return _AnswerRecordModel.fromJson(json);
}

/// @nodoc
mixin _$AnswerRecordModel {
  int? get id => throw _privateConstructorUsedError;
  int get questionId => throw _privateConstructorUsedError;
  String get userAnswer => throw _privateConstructorUsedError;
  bool get isCorrect => throw _privateConstructorUsedError;
  int get timeSpent => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  int? get examSessionId => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this AnswerRecordModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnswerRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnswerRecordModelCopyWith<AnswerRecordModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnswerRecordModelCopyWith<$Res> {
  factory $AnswerRecordModelCopyWith(
    AnswerRecordModel value,
    $Res Function(AnswerRecordModel) then,
  ) = _$AnswerRecordModelCopyWithImpl<$Res, AnswerRecordModel>;
  @useResult
  $Res call({
    int? id,
    int questionId,
    String userAnswer,
    bool isCorrect,
    int timeSpent,
    String source,
    int? examSessionId,
    DateTime? createdAt,
  });
}

/// @nodoc
class _$AnswerRecordModelCopyWithImpl<$Res, $Val extends AnswerRecordModel>
    implements $AnswerRecordModelCopyWith<$Res> {
  _$AnswerRecordModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnswerRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? questionId = null,
    Object? userAnswer = null,
    Object? isCorrect = null,
    Object? timeSpent = null,
    Object? source = null,
    Object? examSessionId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            questionId: null == questionId
                ? _value.questionId
                : questionId // ignore: cast_nullable_to_non_nullable
                      as int,
            userAnswer: null == userAnswer
                ? _value.userAnswer
                : userAnswer // ignore: cast_nullable_to_non_nullable
                      as String,
            isCorrect: null == isCorrect
                ? _value.isCorrect
                : isCorrect // ignore: cast_nullable_to_non_nullable
                      as bool,
            timeSpent: null == timeSpent
                ? _value.timeSpent
                : timeSpent // ignore: cast_nullable_to_non_nullable
                      as int,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            examSessionId: freezed == examSessionId
                ? _value.examSessionId
                : examSessionId // ignore: cast_nullable_to_non_nullable
                      as int?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnswerRecordModelImplCopyWith<$Res>
    implements $AnswerRecordModelCopyWith<$Res> {
  factory _$$AnswerRecordModelImplCopyWith(
    _$AnswerRecordModelImpl value,
    $Res Function(_$AnswerRecordModelImpl) then,
  ) = __$$AnswerRecordModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    int questionId,
    String userAnswer,
    bool isCorrect,
    int timeSpent,
    String source,
    int? examSessionId,
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$AnswerRecordModelImplCopyWithImpl<$Res>
    extends _$AnswerRecordModelCopyWithImpl<$Res, _$AnswerRecordModelImpl>
    implements _$$AnswerRecordModelImplCopyWith<$Res> {
  __$$AnswerRecordModelImplCopyWithImpl(
    _$AnswerRecordModelImpl _value,
    $Res Function(_$AnswerRecordModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnswerRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? questionId = null,
    Object? userAnswer = null,
    Object? isCorrect = null,
    Object? timeSpent = null,
    Object? source = null,
    Object? examSessionId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$AnswerRecordModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        questionId: null == questionId
            ? _value.questionId
            : questionId // ignore: cast_nullable_to_non_nullable
                  as int,
        userAnswer: null == userAnswer
            ? _value.userAnswer
            : userAnswer // ignore: cast_nullable_to_non_nullable
                  as String,
        isCorrect: null == isCorrect
            ? _value.isCorrect
            : isCorrect // ignore: cast_nullable_to_non_nullable
                  as bool,
        timeSpent: null == timeSpent
            ? _value.timeSpent
            : timeSpent // ignore: cast_nullable_to_non_nullable
                  as int,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        examSessionId: freezed == examSessionId
            ? _value.examSessionId
            : examSessionId // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnswerRecordModelImpl implements _AnswerRecordModel {
  const _$AnswerRecordModelImpl({
    this.id,
    required this.questionId,
    required this.userAnswer,
    required this.isCorrect,
    this.timeSpent = 0,
    required this.source,
    this.examSessionId,
    this.createdAt,
  });

  factory _$AnswerRecordModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnswerRecordModelImplFromJson(json);

  @override
  final int? id;
  @override
  final int questionId;
  @override
  final String userAnswer;
  @override
  final bool isCorrect;
  @override
  @JsonKey()
  final int timeSpent;
  @override
  final String source;
  @override
  final int? examSessionId;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'AnswerRecordModel(id: $id, questionId: $questionId, userAnswer: $userAnswer, isCorrect: $isCorrect, timeSpent: $timeSpent, source: $source, examSessionId: $examSessionId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerRecordModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId) &&
            (identical(other.userAnswer, userAnswer) ||
                other.userAnswer == userAnswer) &&
            (identical(other.isCorrect, isCorrect) ||
                other.isCorrect == isCorrect) &&
            (identical(other.timeSpent, timeSpent) ||
                other.timeSpent == timeSpent) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.examSessionId, examSessionId) ||
                other.examSessionId == examSessionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    questionId,
    userAnswer,
    isCorrect,
    timeSpent,
    source,
    examSessionId,
    createdAt,
  );

  /// Create a copy of AnswerRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerRecordModelImplCopyWith<_$AnswerRecordModelImpl> get copyWith =>
      __$$AnswerRecordModelImplCopyWithImpl<_$AnswerRecordModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnswerRecordModelImplToJson(this);
  }
}

abstract class _AnswerRecordModel implements AnswerRecordModel {
  const factory _AnswerRecordModel({
    final int? id,
    required final int questionId,
    required final String userAnswer,
    required final bool isCorrect,
    final int timeSpent,
    required final String source,
    final int? examSessionId,
    final DateTime? createdAt,
  }) = _$AnswerRecordModelImpl;

  factory _AnswerRecordModel.fromJson(Map<String, dynamic> json) =
      _$AnswerRecordModelImpl.fromJson;

  @override
  int? get id;
  @override
  int get questionId;
  @override
  String get userAnswer;
  @override
  bool get isCorrect;
  @override
  int get timeSpent;
  @override
  String get source;
  @override
  int? get examSessionId;
  @override
  DateTime? get createdAt;

  /// Create a copy of AnswerRecordModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnswerRecordModelImplCopyWith<_$AnswerRecordModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
