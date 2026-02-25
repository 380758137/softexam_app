// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'practice_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PracticeState {
  List<QuestionModel> get questions => throw _privateConstructorUsedError;
  int get currentIndex => throw _privateConstructorUsedError;
  Map<int, String> get userAnswers => throw _privateConstructorUsedError;
  Map<int, bool> get answerResults => throw _privateConstructorUsedError;
  int get startTime => throw _privateConstructorUsedError;
  String get mode => throw _privateConstructorUsedError;
  bool get showExplanation => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;

  /// Create a copy of PracticeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PracticeStateCopyWith<PracticeState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PracticeStateCopyWith<$Res> {
  factory $PracticeStateCopyWith(
    PracticeState value,
    $Res Function(PracticeState) then,
  ) = _$PracticeStateCopyWithImpl<$Res, PracticeState>;
  @useResult
  $Res call({
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, String> userAnswers,
    Map<int, bool> answerResults,
    int startTime,
    String mode,
    bool showExplanation,
    bool isCompleted,
  });
}

/// @nodoc
class _$PracticeStateCopyWithImpl<$Res, $Val extends PracticeState>
    implements $PracticeStateCopyWith<$Res> {
  _$PracticeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PracticeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questions = null,
    Object? currentIndex = null,
    Object? userAnswers = null,
    Object? answerResults = null,
    Object? startTime = null,
    Object? mode = null,
    Object? showExplanation = null,
    Object? isCompleted = null,
  }) {
    return _then(
      _value.copyWith(
            questions: null == questions
                ? _value.questions
                : questions // ignore: cast_nullable_to_non_nullable
                      as List<QuestionModel>,
            currentIndex: null == currentIndex
                ? _value.currentIndex
                : currentIndex // ignore: cast_nullable_to_non_nullable
                      as int,
            userAnswers: null == userAnswers
                ? _value.userAnswers
                : userAnswers // ignore: cast_nullable_to_non_nullable
                      as Map<int, String>,
            answerResults: null == answerResults
                ? _value.answerResults
                : answerResults // ignore: cast_nullable_to_non_nullable
                      as Map<int, bool>,
            startTime: null == startTime
                ? _value.startTime
                : startTime // ignore: cast_nullable_to_non_nullable
                      as int,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as String,
            showExplanation: null == showExplanation
                ? _value.showExplanation
                : showExplanation // ignore: cast_nullable_to_non_nullable
                      as bool,
            isCompleted: null == isCompleted
                ? _value.isCompleted
                : isCompleted // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PracticeStateImplCopyWith<$Res>
    implements $PracticeStateCopyWith<$Res> {
  factory _$$PracticeStateImplCopyWith(
    _$PracticeStateImpl value,
    $Res Function(_$PracticeStateImpl) then,
  ) = __$$PracticeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, String> userAnswers,
    Map<int, bool> answerResults,
    int startTime,
    String mode,
    bool showExplanation,
    bool isCompleted,
  });
}

/// @nodoc
class __$$PracticeStateImplCopyWithImpl<$Res>
    extends _$PracticeStateCopyWithImpl<$Res, _$PracticeStateImpl>
    implements _$$PracticeStateImplCopyWith<$Res> {
  __$$PracticeStateImplCopyWithImpl(
    _$PracticeStateImpl _value,
    $Res Function(_$PracticeStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PracticeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? questions = null,
    Object? currentIndex = null,
    Object? userAnswers = null,
    Object? answerResults = null,
    Object? startTime = null,
    Object? mode = null,
    Object? showExplanation = null,
    Object? isCompleted = null,
  }) {
    return _then(
      _$PracticeStateImpl(
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<QuestionModel>,
        currentIndex: null == currentIndex
            ? _value.currentIndex
            : currentIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        userAnswers: null == userAnswers
            ? _value._userAnswers
            : userAnswers // ignore: cast_nullable_to_non_nullable
                  as Map<int, String>,
        answerResults: null == answerResults
            ? _value._answerResults
            : answerResults // ignore: cast_nullable_to_non_nullable
                  as Map<int, bool>,
        startTime: null == startTime
            ? _value.startTime
            : startTime // ignore: cast_nullable_to_non_nullable
                  as int,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        showExplanation: null == showExplanation
            ? _value.showExplanation
            : showExplanation // ignore: cast_nullable_to_non_nullable
                  as bool,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$PracticeStateImpl implements _PracticeState {
  const _$PracticeStateImpl({
    required final List<QuestionModel> questions,
    required this.currentIndex,
    required final Map<int, String> userAnswers,
    required final Map<int, bool> answerResults,
    required this.startTime,
    required this.mode,
    this.showExplanation = false,
    this.isCompleted = false,
  }) : _questions = questions,
       _userAnswers = userAnswers,
       _answerResults = answerResults;

  final List<QuestionModel> _questions;
  @override
  List<QuestionModel> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  final int currentIndex;
  final Map<int, String> _userAnswers;
  @override
  Map<int, String> get userAnswers {
    if (_userAnswers is EqualUnmodifiableMapView) return _userAnswers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_userAnswers);
  }

  final Map<int, bool> _answerResults;
  @override
  Map<int, bool> get answerResults {
    if (_answerResults is EqualUnmodifiableMapView) return _answerResults;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_answerResults);
  }

  @override
  final int startTime;
  @override
  final String mode;
  @override
  @JsonKey()
  final bool showExplanation;
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'PracticeState(questions: $questions, currentIndex: $currentIndex, userAnswers: $userAnswers, answerResults: $answerResults, startTime: $startTime, mode: $mode, showExplanation: $showExplanation, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PracticeStateImpl &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ) &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex) &&
            const DeepCollectionEquality().equals(
              other._userAnswers,
              _userAnswers,
            ) &&
            const DeepCollectionEquality().equals(
              other._answerResults,
              _answerResults,
            ) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.showExplanation, showExplanation) ||
                other.showExplanation == showExplanation) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_questions),
    currentIndex,
    const DeepCollectionEquality().hash(_userAnswers),
    const DeepCollectionEquality().hash(_answerResults),
    startTime,
    mode,
    showExplanation,
    isCompleted,
  );

  /// Create a copy of PracticeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PracticeStateImplCopyWith<_$PracticeStateImpl> get copyWith =>
      __$$PracticeStateImplCopyWithImpl<_$PracticeStateImpl>(this, _$identity);
}

abstract class _PracticeState implements PracticeState {
  const factory _PracticeState({
    required final List<QuestionModel> questions,
    required final int currentIndex,
    required final Map<int, String> userAnswers,
    required final Map<int, bool> answerResults,
    required final int startTime,
    required final String mode,
    final bool showExplanation,
    final bool isCompleted,
  }) = _$PracticeStateImpl;

  @override
  List<QuestionModel> get questions;
  @override
  int get currentIndex;
  @override
  Map<int, String> get userAnswers;
  @override
  Map<int, bool> get answerResults;
  @override
  int get startTime;
  @override
  String get mode;
  @override
  bool get showExplanation;
  @override
  bool get isCompleted;

  /// Create a copy of PracticeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PracticeStateImplCopyWith<_$PracticeStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$PracticeConfig {
  String get session => throw _privateConstructorUsedError;
  String get mode => throw _privateConstructorUsedError;
  int? get year => throw _privateConstructorUsedError;
  String? get tag => throw _privateConstructorUsedError;
  int get questionCount => throw _privateConstructorUsedError;

  /// Create a copy of PracticeConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PracticeConfigCopyWith<PracticeConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PracticeConfigCopyWith<$Res> {
  factory $PracticeConfigCopyWith(
    PracticeConfig value,
    $Res Function(PracticeConfig) then,
  ) = _$PracticeConfigCopyWithImpl<$Res, PracticeConfig>;
  @useResult
  $Res call({
    String session,
    String mode,
    int? year,
    String? tag,
    int questionCount,
  });
}

/// @nodoc
class _$PracticeConfigCopyWithImpl<$Res, $Val extends PracticeConfig>
    implements $PracticeConfigCopyWith<$Res> {
  _$PracticeConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PracticeConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? session = null,
    Object? mode = null,
    Object? year = freezed,
    Object? tag = freezed,
    Object? questionCount = null,
  }) {
    return _then(
      _value.copyWith(
            session: null == session
                ? _value.session
                : session // ignore: cast_nullable_to_non_nullable
                      as String,
            mode: null == mode
                ? _value.mode
                : mode // ignore: cast_nullable_to_non_nullable
                      as String,
            year: freezed == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as int?,
            tag: freezed == tag
                ? _value.tag
                : tag // ignore: cast_nullable_to_non_nullable
                      as String?,
            questionCount: null == questionCount
                ? _value.questionCount
                : questionCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PracticeConfigImplCopyWith<$Res>
    implements $PracticeConfigCopyWith<$Res> {
  factory _$$PracticeConfigImplCopyWith(
    _$PracticeConfigImpl value,
    $Res Function(_$PracticeConfigImpl) then,
  ) = __$$PracticeConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String session,
    String mode,
    int? year,
    String? tag,
    int questionCount,
  });
}

/// @nodoc
class __$$PracticeConfigImplCopyWithImpl<$Res>
    extends _$PracticeConfigCopyWithImpl<$Res, _$PracticeConfigImpl>
    implements _$$PracticeConfigImplCopyWith<$Res> {
  __$$PracticeConfigImplCopyWithImpl(
    _$PracticeConfigImpl _value,
    $Res Function(_$PracticeConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PracticeConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? session = null,
    Object? mode = null,
    Object? year = freezed,
    Object? tag = freezed,
    Object? questionCount = null,
  }) {
    return _then(
      _$PracticeConfigImpl(
        session: null == session
            ? _value.session
            : session // ignore: cast_nullable_to_non_nullable
                  as String,
        mode: null == mode
            ? _value.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as String,
        year: freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int?,
        tag: freezed == tag
            ? _value.tag
            : tag // ignore: cast_nullable_to_non_nullable
                  as String?,
        questionCount: null == questionCount
            ? _value.questionCount
            : questionCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$PracticeConfigImpl implements _PracticeConfig {
  const _$PracticeConfigImpl({
    this.session = 'morning',
    this.mode = 'sequential',
    this.year,
    this.tag,
    this.questionCount = 20,
  });

  @override
  @JsonKey()
  final String session;
  @override
  @JsonKey()
  final String mode;
  @override
  final int? year;
  @override
  final String? tag;
  @override
  @JsonKey()
  final int questionCount;

  @override
  String toString() {
    return 'PracticeConfig(session: $session, mode: $mode, year: $year, tag: $tag, questionCount: $questionCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PracticeConfigImpl &&
            (identical(other.session, session) || other.session == session) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.tag, tag) || other.tag == tag) &&
            (identical(other.questionCount, questionCount) ||
                other.questionCount == questionCount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, session, mode, year, tag, questionCount);

  /// Create a copy of PracticeConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PracticeConfigImplCopyWith<_$PracticeConfigImpl> get copyWith =>
      __$$PracticeConfigImplCopyWithImpl<_$PracticeConfigImpl>(
        this,
        _$identity,
      );
}

abstract class _PracticeConfig implements PracticeConfig {
  const factory _PracticeConfig({
    final String session,
    final String mode,
    final int? year,
    final String? tag,
    final int questionCount,
  }) = _$PracticeConfigImpl;

  @override
  String get session;
  @override
  String get mode;
  @override
  int? get year;
  @override
  String? get tag;
  @override
  int get questionCount;

  /// Create a copy of PracticeConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PracticeConfigImplCopyWith<_$PracticeConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
