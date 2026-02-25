// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'choice':
      return ChoiceQuestion.fromJson(json);
    case 'caseAnalysis':
      return CaseAnalysisQuestion.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'QuestionModel',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$QuestionModel {
  int get id => throw _privateConstructorUsedError;
  String get subject => throw _privateConstructorUsedError;
  String get session => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  int get month => throw _privateConstructorUsedError;
  int get questionNumber => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get answer => throw _privateConstructorUsedError;
  String? get explanation => throw _privateConstructorUsedError;
  int get difficulty => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )
    choice,
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )
    caseAnalysis,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChoiceQuestion value) choice,
    required TResult Function(CaseAnalysisQuestion value) caseAnalysis,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChoiceQuestion value)? choice,
    TResult? Function(CaseAnalysisQuestion value)? caseAnalysis,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChoiceQuestion value)? choice,
    TResult Function(CaseAnalysisQuestion value)? caseAnalysis,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;

  /// Serializes this QuestionModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuestionModelCopyWith<QuestionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuestionModelCopyWith<$Res> {
  factory $QuestionModelCopyWith(
    QuestionModel value,
    $Res Function(QuestionModel) then,
  ) = _$QuestionModelCopyWithImpl<$Res, QuestionModel>;
  @useResult
  $Res call({
    int id,
    String subject,
    String session,
    int year,
    int month,
    int questionNumber,
    List<String> tags,
    String content,
    String answer,
    String? explanation,
    int difficulty,
  });
}

/// @nodoc
class _$QuestionModelCopyWithImpl<$Res, $Val extends QuestionModel>
    implements $QuestionModelCopyWith<$Res> {
  _$QuestionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subject = null,
    Object? session = null,
    Object? year = null,
    Object? month = null,
    Object? questionNumber = null,
    Object? tags = null,
    Object? content = null,
    Object? answer = null,
    Object? explanation = freezed,
    Object? difficulty = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            subject: null == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String,
            session: null == session
                ? _value.session
                : session // ignore: cast_nullable_to_non_nullable
                      as String,
            year: null == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as int,
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as int,
            questionNumber: null == questionNumber
                ? _value.questionNumber
                : questionNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            answer: null == answer
                ? _value.answer
                : answer // ignore: cast_nullable_to_non_nullable
                      as String,
            explanation: freezed == explanation
                ? _value.explanation
                : explanation // ignore: cast_nullable_to_non_nullable
                      as String?,
            difficulty: null == difficulty
                ? _value.difficulty
                : difficulty // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ChoiceQuestionImplCopyWith<$Res>
    implements $QuestionModelCopyWith<$Res> {
  factory _$$ChoiceQuestionImplCopyWith(
    _$ChoiceQuestionImpl value,
    $Res Function(_$ChoiceQuestionImpl) then,
  ) = __$$ChoiceQuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String subject,
    String session,
    int year,
    int month,
    int questionNumber,
    List<String> tags,
    String content,
    Map<String, String> options,
    String answer,
    String? explanation,
    int difficulty,
  });
}

/// @nodoc
class __$$ChoiceQuestionImplCopyWithImpl<$Res>
    extends _$QuestionModelCopyWithImpl<$Res, _$ChoiceQuestionImpl>
    implements _$$ChoiceQuestionImplCopyWith<$Res> {
  __$$ChoiceQuestionImplCopyWithImpl(
    _$ChoiceQuestionImpl _value,
    $Res Function(_$ChoiceQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subject = null,
    Object? session = null,
    Object? year = null,
    Object? month = null,
    Object? questionNumber = null,
    Object? tags = null,
    Object? content = null,
    Object? options = null,
    Object? answer = null,
    Object? explanation = freezed,
    Object? difficulty = null,
  }) {
    return _then(
      _$ChoiceQuestionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        session: null == session
            ? _value.session
            : session // ignore: cast_nullable_to_non_nullable
                  as String,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int,
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as int,
        questionNumber: null == questionNumber
            ? _value.questionNumber
            : questionNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        options: null == options
            ? _value._options
            : options // ignore: cast_nullable_to_non_nullable
                  as Map<String, String>,
        answer: null == answer
            ? _value.answer
            : answer // ignore: cast_nullable_to_non_nullable
                  as String,
        explanation: freezed == explanation
            ? _value.explanation
            : explanation // ignore: cast_nullable_to_non_nullable
                  as String?,
        difficulty: null == difficulty
            ? _value.difficulty
            : difficulty // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ChoiceQuestionImpl implements ChoiceQuestion {
  const _$ChoiceQuestionImpl({
    required this.id,
    required this.subject,
    required this.session,
    required this.year,
    required this.month,
    required this.questionNumber,
    required final List<String> tags,
    required this.content,
    required final Map<String, String> options,
    required this.answer,
    this.explanation,
    this.difficulty = 3,
    final String? $type,
  }) : _tags = tags,
       _options = options,
       $type = $type ?? 'choice';

  factory _$ChoiceQuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChoiceQuestionImplFromJson(json);

  @override
  final int id;
  @override
  final String subject;
  @override
  final String session;
  @override
  final int year;
  @override
  final int month;
  @override
  final int questionNumber;
  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String content;
  final Map<String, String> _options;
  @override
  Map<String, String> get options {
    if (_options is EqualUnmodifiableMapView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_options);
  }

  @override
  final String answer;
  @override
  final String? explanation;
  @override
  @JsonKey()
  final int difficulty;

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'QuestionModel.choice(id: $id, subject: $subject, session: $session, year: $year, month: $month, questionNumber: $questionNumber, tags: $tags, content: $content, options: $options, answer: $answer, explanation: $explanation, difficulty: $difficulty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChoiceQuestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.questionNumber, questionNumber) ||
                other.questionNumber == questionNumber) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    subject,
    session,
    year,
    month,
    questionNumber,
    const DeepCollectionEquality().hash(_tags),
    content,
    const DeepCollectionEquality().hash(_options),
    answer,
    explanation,
    difficulty,
  );

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ChoiceQuestionImplCopyWith<_$ChoiceQuestionImpl> get copyWith =>
      __$$ChoiceQuestionImplCopyWithImpl<_$ChoiceQuestionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )
    choice,
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )
    caseAnalysis,
  }) {
    return choice(
      id,
      subject,
      session,
      year,
      month,
      questionNumber,
      tags,
      content,
      options,
      answer,
      explanation,
      difficulty,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
  }) {
    return choice?.call(
      id,
      subject,
      session,
      year,
      month,
      questionNumber,
      tags,
      content,
      options,
      answer,
      explanation,
      difficulty,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
    required TResult orElse(),
  }) {
    if (choice != null) {
      return choice(
        id,
        subject,
        session,
        year,
        month,
        questionNumber,
        tags,
        content,
        options,
        answer,
        explanation,
        difficulty,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChoiceQuestion value) choice,
    required TResult Function(CaseAnalysisQuestion value) caseAnalysis,
  }) {
    return choice(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChoiceQuestion value)? choice,
    TResult? Function(CaseAnalysisQuestion value)? caseAnalysis,
  }) {
    return choice?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChoiceQuestion value)? choice,
    TResult Function(CaseAnalysisQuestion value)? caseAnalysis,
    required TResult orElse(),
  }) {
    if (choice != null) {
      return choice(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$ChoiceQuestionImplToJson(this);
  }
}

abstract class ChoiceQuestion implements QuestionModel {
  const factory ChoiceQuestion({
    required final int id,
    required final String subject,
    required final String session,
    required final int year,
    required final int month,
    required final int questionNumber,
    required final List<String> tags,
    required final String content,
    required final Map<String, String> options,
    required final String answer,
    final String? explanation,
    final int difficulty,
  }) = _$ChoiceQuestionImpl;

  factory ChoiceQuestion.fromJson(Map<String, dynamic> json) =
      _$ChoiceQuestionImpl.fromJson;

  @override
  int get id;
  @override
  String get subject;
  @override
  String get session;
  @override
  int get year;
  @override
  int get month;
  @override
  int get questionNumber;
  @override
  List<String> get tags;
  @override
  String get content;
  Map<String, String> get options;
  @override
  String get answer;
  @override
  String? get explanation;
  @override
  int get difficulty;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ChoiceQuestionImplCopyWith<_$ChoiceQuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CaseAnalysisQuestionImplCopyWith<$Res>
    implements $QuestionModelCopyWith<$Res> {
  factory _$$CaseAnalysisQuestionImplCopyWith(
    _$CaseAnalysisQuestionImpl value,
    $Res Function(_$CaseAnalysisQuestionImpl) then,
  ) = __$$CaseAnalysisQuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String subject,
    String session,
    int year,
    int month,
    int questionNumber,
    List<String> tags,
    String content,
    String answer,
    String? explanation,
    int difficulty,
    List<SubQuestion> subQuestions,
  });
}

/// @nodoc
class __$$CaseAnalysisQuestionImplCopyWithImpl<$Res>
    extends _$QuestionModelCopyWithImpl<$Res, _$CaseAnalysisQuestionImpl>
    implements _$$CaseAnalysisQuestionImplCopyWith<$Res> {
  __$$CaseAnalysisQuestionImplCopyWithImpl(
    _$CaseAnalysisQuestionImpl _value,
    $Res Function(_$CaseAnalysisQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? subject = null,
    Object? session = null,
    Object? year = null,
    Object? month = null,
    Object? questionNumber = null,
    Object? tags = null,
    Object? content = null,
    Object? answer = null,
    Object? explanation = freezed,
    Object? difficulty = null,
    Object? subQuestions = null,
  }) {
    return _then(
      _$CaseAnalysisQuestionImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        subject: null == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String,
        session: null == session
            ? _value.session
            : session // ignore: cast_nullable_to_non_nullable
                  as String,
        year: null == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int,
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as int,
        questionNumber: null == questionNumber
            ? _value.questionNumber
            : questionNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        answer: null == answer
            ? _value.answer
            : answer // ignore: cast_nullable_to_non_nullable
                  as String,
        explanation: freezed == explanation
            ? _value.explanation
            : explanation // ignore: cast_nullable_to_non_nullable
                  as String?,
        difficulty: null == difficulty
            ? _value.difficulty
            : difficulty // ignore: cast_nullable_to_non_nullable
                  as int,
        subQuestions: null == subQuestions
            ? _value._subQuestions
            : subQuestions // ignore: cast_nullable_to_non_nullable
                  as List<SubQuestion>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CaseAnalysisQuestionImpl implements CaseAnalysisQuestion {
  const _$CaseAnalysisQuestionImpl({
    required this.id,
    required this.subject,
    required this.session,
    required this.year,
    required this.month,
    required this.questionNumber,
    required final List<String> tags,
    required this.content,
    required this.answer,
    this.explanation,
    this.difficulty = 3,
    final List<SubQuestion> subQuestions = const [],
    final String? $type,
  }) : _tags = tags,
       _subQuestions = subQuestions,
       $type = $type ?? 'caseAnalysis';

  factory _$CaseAnalysisQuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$CaseAnalysisQuestionImplFromJson(json);

  @override
  final int id;
  @override
  final String subject;
  @override
  final String session;
  @override
  final int year;
  @override
  final int month;
  @override
  final int questionNumber;
  final List<String> _tags;
  @override
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String content;
  @override
  final String answer;
  @override
  final String? explanation;
  @override
  @JsonKey()
  final int difficulty;
  final List<SubQuestion> _subQuestions;
  @override
  @JsonKey()
  List<SubQuestion> get subQuestions {
    if (_subQuestions is EqualUnmodifiableListView) return _subQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subQuestions);
  }

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  String toString() {
    return 'QuestionModel.caseAnalysis(id: $id, subject: $subject, session: $session, year: $year, month: $month, questionNumber: $questionNumber, tags: $tags, content: $content, answer: $answer, explanation: $explanation, difficulty: $difficulty, subQuestions: $subQuestions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaseAnalysisQuestionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.questionNumber, questionNumber) ||
                other.questionNumber == questionNumber) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            (identical(other.difficulty, difficulty) ||
                other.difficulty == difficulty) &&
            const DeepCollectionEquality().equals(
              other._subQuestions,
              _subQuestions,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    subject,
    session,
    year,
    month,
    questionNumber,
    const DeepCollectionEquality().hash(_tags),
    content,
    answer,
    explanation,
    difficulty,
    const DeepCollectionEquality().hash(_subQuestions),
  );

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaseAnalysisQuestionImplCopyWith<_$CaseAnalysisQuestionImpl>
  get copyWith =>
      __$$CaseAnalysisQuestionImplCopyWithImpl<_$CaseAnalysisQuestionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )
    choice,
    required TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )
    caseAnalysis,
  }) {
    return caseAnalysis(
      id,
      subject,
      session,
      year,
      month,
      questionNumber,
      tags,
      content,
      answer,
      explanation,
      difficulty,
      subQuestions,
    );
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult? Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
  }) {
    return caseAnalysis?.call(
      id,
      subject,
      session,
      year,
      month,
      questionNumber,
      tags,
      content,
      answer,
      explanation,
      difficulty,
      subQuestions,
    );
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      Map<String, String> options,
      String answer,
      String? explanation,
      int difficulty,
    )?
    choice,
    TResult Function(
      int id,
      String subject,
      String session,
      int year,
      int month,
      int questionNumber,
      List<String> tags,
      String content,
      String answer,
      String? explanation,
      int difficulty,
      List<SubQuestion> subQuestions,
    )?
    caseAnalysis,
    required TResult orElse(),
  }) {
    if (caseAnalysis != null) {
      return caseAnalysis(
        id,
        subject,
        session,
        year,
        month,
        questionNumber,
        tags,
        content,
        answer,
        explanation,
        difficulty,
        subQuestions,
      );
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChoiceQuestion value) choice,
    required TResult Function(CaseAnalysisQuestion value) caseAnalysis,
  }) {
    return caseAnalysis(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChoiceQuestion value)? choice,
    TResult? Function(CaseAnalysisQuestion value)? caseAnalysis,
  }) {
    return caseAnalysis?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChoiceQuestion value)? choice,
    TResult Function(CaseAnalysisQuestion value)? caseAnalysis,
    required TResult orElse(),
  }) {
    if (caseAnalysis != null) {
      return caseAnalysis(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$CaseAnalysisQuestionImplToJson(this);
  }
}

abstract class CaseAnalysisQuestion implements QuestionModel {
  const factory CaseAnalysisQuestion({
    required final int id,
    required final String subject,
    required final String session,
    required final int year,
    required final int month,
    required final int questionNumber,
    required final List<String> tags,
    required final String content,
    required final String answer,
    final String? explanation,
    final int difficulty,
    final List<SubQuestion> subQuestions,
  }) = _$CaseAnalysisQuestionImpl;

  factory CaseAnalysisQuestion.fromJson(Map<String, dynamic> json) =
      _$CaseAnalysisQuestionImpl.fromJson;

  @override
  int get id;
  @override
  String get subject;
  @override
  String get session;
  @override
  int get year;
  @override
  int get month;
  @override
  int get questionNumber;
  @override
  List<String> get tags;
  @override
  String get content;
  @override
  String get answer;
  @override
  String? get explanation;
  @override
  int get difficulty;
  List<SubQuestion> get subQuestions;

  /// Create a copy of QuestionModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaseAnalysisQuestionImplCopyWith<_$CaseAnalysisQuestionImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SubQuestion _$SubQuestionFromJson(Map<String, dynamic> json) {
  return _SubQuestion.fromJson(json);
}

/// @nodoc
mixin _$SubQuestion {
  int get subNumber => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get answer => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError;

  /// Serializes this SubQuestion to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubQuestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubQuestionCopyWith<SubQuestion> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubQuestionCopyWith<$Res> {
  factory $SubQuestionCopyWith(
    SubQuestion value,
    $Res Function(SubQuestion) then,
  ) = _$SubQuestionCopyWithImpl<$Res, SubQuestion>;
  @useResult
  $Res call({int subNumber, String content, String answer, int score});
}

/// @nodoc
class _$SubQuestionCopyWithImpl<$Res, $Val extends SubQuestion>
    implements $SubQuestionCopyWith<$Res> {
  _$SubQuestionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubQuestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subNumber = null,
    Object? content = null,
    Object? answer = null,
    Object? score = null,
  }) {
    return _then(
      _value.copyWith(
            subNumber: null == subNumber
                ? _value.subNumber
                : subNumber // ignore: cast_nullable_to_non_nullable
                      as int,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            answer: null == answer
                ? _value.answer
                : answer // ignore: cast_nullable_to_non_nullable
                      as String,
            score: null == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SubQuestionImplCopyWith<$Res>
    implements $SubQuestionCopyWith<$Res> {
  factory _$$SubQuestionImplCopyWith(
    _$SubQuestionImpl value,
    $Res Function(_$SubQuestionImpl) then,
  ) = __$$SubQuestionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int subNumber, String content, String answer, int score});
}

/// @nodoc
class __$$SubQuestionImplCopyWithImpl<$Res>
    extends _$SubQuestionCopyWithImpl<$Res, _$SubQuestionImpl>
    implements _$$SubQuestionImplCopyWith<$Res> {
  __$$SubQuestionImplCopyWithImpl(
    _$SubQuestionImpl _value,
    $Res Function(_$SubQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SubQuestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subNumber = null,
    Object? content = null,
    Object? answer = null,
    Object? score = null,
  }) {
    return _then(
      _$SubQuestionImpl(
        subNumber: null == subNumber
            ? _value.subNumber
            : subNumber // ignore: cast_nullable_to_non_nullable
                  as int,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        answer: null == answer
            ? _value.answer
            : answer // ignore: cast_nullable_to_non_nullable
                  as String,
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SubQuestionImpl implements _SubQuestion {
  const _$SubQuestionImpl({
    required this.subNumber,
    required this.content,
    required this.answer,
    this.score = 0,
  });

  factory _$SubQuestionImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubQuestionImplFromJson(json);

  @override
  final int subNumber;
  @override
  final String content;
  @override
  final String answer;
  @override
  @JsonKey()
  final int score;

  @override
  String toString() {
    return 'SubQuestion(subNumber: $subNumber, content: $content, answer: $answer, score: $score)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubQuestionImpl &&
            (identical(other.subNumber, subNumber) ||
                other.subNumber == subNumber) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.answer, answer) || other.answer == answer) &&
            (identical(other.score, score) || other.score == score));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, subNumber, content, answer, score);

  /// Create a copy of SubQuestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubQuestionImplCopyWith<_$SubQuestionImpl> get copyWith =>
      __$$SubQuestionImplCopyWithImpl<_$SubQuestionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubQuestionImplToJson(this);
  }
}

abstract class _SubQuestion implements SubQuestion {
  const factory _SubQuestion({
    required final int subNumber,
    required final String content,
    required final String answer,
    final int score,
  }) = _$SubQuestionImpl;

  factory _SubQuestion.fromJson(Map<String, dynamic> json) =
      _$SubQuestionImpl.fromJson;

  @override
  int get subNumber;
  @override
  String get content;
  @override
  String get answer;
  @override
  int get score;

  /// Create a copy of SubQuestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubQuestionImplCopyWith<_$SubQuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
