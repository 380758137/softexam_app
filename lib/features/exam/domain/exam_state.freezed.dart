// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exam_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ExamState {
  int get sessionId => throw _privateConstructorUsedError;
  List<QuestionModel> get questions => throw _privateConstructorUsedError;
  int get currentIndex => throw _privateConstructorUsedError;
  Map<int, String> get userAnswers => throw _privateConstructorUsedError;
  int get timeLimit => throw _privateConstructorUsedError;
  int get remainingSeconds => throw _privateConstructorUsedError;
  Map<int, bool> get markedQuestions => throw _privateConstructorUsedError;
  bool get isSubmitted => throw _privateConstructorUsedError;

  /// Create a copy of ExamState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExamStateCopyWith<ExamState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamStateCopyWith<$Res> {
  factory $ExamStateCopyWith(ExamState value, $Res Function(ExamState) then) =
      _$ExamStateCopyWithImpl<$Res, ExamState>;
  @useResult
  $Res call({
    int sessionId,
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, String> userAnswers,
    int timeLimit,
    int remainingSeconds,
    Map<int, bool> markedQuestions,
    bool isSubmitted,
  });
}

/// @nodoc
class _$ExamStateCopyWithImpl<$Res, $Val extends ExamState>
    implements $ExamStateCopyWith<$Res> {
  _$ExamStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExamState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? questions = null,
    Object? currentIndex = null,
    Object? userAnswers = null,
    Object? timeLimit = null,
    Object? remainingSeconds = null,
    Object? markedQuestions = null,
    Object? isSubmitted = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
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
            timeLimit: null == timeLimit
                ? _value.timeLimit
                : timeLimit // ignore: cast_nullable_to_non_nullable
                      as int,
            remainingSeconds: null == remainingSeconds
                ? _value.remainingSeconds
                : remainingSeconds // ignore: cast_nullable_to_non_nullable
                      as int,
            markedQuestions: null == markedQuestions
                ? _value.markedQuestions
                : markedQuestions // ignore: cast_nullable_to_non_nullable
                      as Map<int, bool>,
            isSubmitted: null == isSubmitted
                ? _value.isSubmitted
                : isSubmitted // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExamStateImplCopyWith<$Res>
    implements $ExamStateCopyWith<$Res> {
  factory _$$ExamStateImplCopyWith(
    _$ExamStateImpl value,
    $Res Function(_$ExamStateImpl) then,
  ) = __$$ExamStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, String> userAnswers,
    int timeLimit,
    int remainingSeconds,
    Map<int, bool> markedQuestions,
    bool isSubmitted,
  });
}

/// @nodoc
class __$$ExamStateImplCopyWithImpl<$Res>
    extends _$ExamStateCopyWithImpl<$Res, _$ExamStateImpl>
    implements _$$ExamStateImplCopyWith<$Res> {
  __$$ExamStateImplCopyWithImpl(
    _$ExamStateImpl _value,
    $Res Function(_$ExamStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExamState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? questions = null,
    Object? currentIndex = null,
    Object? userAnswers = null,
    Object? timeLimit = null,
    Object? remainingSeconds = null,
    Object? markedQuestions = null,
    Object? isSubmitted = null,
  }) {
    return _then(
      _$ExamStateImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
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
        timeLimit: null == timeLimit
            ? _value.timeLimit
            : timeLimit // ignore: cast_nullable_to_non_nullable
                  as int,
        remainingSeconds: null == remainingSeconds
            ? _value.remainingSeconds
            : remainingSeconds // ignore: cast_nullable_to_non_nullable
                  as int,
        markedQuestions: null == markedQuestions
            ? _value._markedQuestions
            : markedQuestions // ignore: cast_nullable_to_non_nullable
                  as Map<int, bool>,
        isSubmitted: null == isSubmitted
            ? _value.isSubmitted
            : isSubmitted // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ExamStateImpl implements _ExamState {
  const _$ExamStateImpl({
    required this.sessionId,
    required final List<QuestionModel> questions,
    required this.currentIndex,
    required final Map<int, String> userAnswers,
    required this.timeLimit,
    required this.remainingSeconds,
    final Map<int, bool> markedQuestions = const {},
    this.isSubmitted = false,
  }) : _questions = questions,
       _userAnswers = userAnswers,
       _markedQuestions = markedQuestions;

  @override
  final int sessionId;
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

  @override
  final int timeLimit;
  @override
  final int remainingSeconds;
  final Map<int, bool> _markedQuestions;
  @override
  @JsonKey()
  Map<int, bool> get markedQuestions {
    if (_markedQuestions is EqualUnmodifiableMapView) return _markedQuestions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_markedQuestions);
  }

  @override
  @JsonKey()
  final bool isSubmitted;

  @override
  String toString() {
    return 'ExamState(sessionId: $sessionId, questions: $questions, currentIndex: $currentIndex, userAnswers: $userAnswers, timeLimit: $timeLimit, remainingSeconds: $remainingSeconds, markedQuestions: $markedQuestions, isSubmitted: $isSubmitted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamStateImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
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
            (identical(other.timeLimit, timeLimit) ||
                other.timeLimit == timeLimit) &&
            (identical(other.remainingSeconds, remainingSeconds) ||
                other.remainingSeconds == remainingSeconds) &&
            const DeepCollectionEquality().equals(
              other._markedQuestions,
              _markedQuestions,
            ) &&
            (identical(other.isSubmitted, isSubmitted) ||
                other.isSubmitted == isSubmitted));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    const DeepCollectionEquality().hash(_questions),
    currentIndex,
    const DeepCollectionEquality().hash(_userAnswers),
    timeLimit,
    remainingSeconds,
    const DeepCollectionEquality().hash(_markedQuestions),
    isSubmitted,
  );

  /// Create a copy of ExamState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamStateImplCopyWith<_$ExamStateImpl> get copyWith =>
      __$$ExamStateImplCopyWithImpl<_$ExamStateImpl>(this, _$identity);
}

abstract class _ExamState implements ExamState {
  const factory _ExamState({
    required final int sessionId,
    required final List<QuestionModel> questions,
    required final int currentIndex,
    required final Map<int, String> userAnswers,
    required final int timeLimit,
    required final int remainingSeconds,
    final Map<int, bool> markedQuestions,
    final bool isSubmitted,
  }) = _$ExamStateImpl;

  @override
  int get sessionId;
  @override
  List<QuestionModel> get questions;
  @override
  int get currentIndex;
  @override
  Map<int, String> get userAnswers;
  @override
  int get timeLimit;
  @override
  int get remainingSeconds;
  @override
  Map<int, bool> get markedQuestions;
  @override
  bool get isSubmitted;

  /// Create a copy of ExamState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExamStateImplCopyWith<_$ExamStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ExamResultData {
  int get sessionId => throw _privateConstructorUsedError;
  int get totalQuestions => throw _privateConstructorUsedError;
  int get correctCount => throw _privateConstructorUsedError;
  int get totalTimeSpent => throw _privateConstructorUsedError;
  int get timeLimit => throw _privateConstructorUsedError;
  double get accuracy => throw _privateConstructorUsedError;
  String get examType => throw _privateConstructorUsedError;
  int? get year => throw _privateConstructorUsedError;
  DateTime get completedAt => throw _privateConstructorUsedError;

  /// Create a copy of ExamResultData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExamResultDataCopyWith<ExamResultData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExamResultDataCopyWith<$Res> {
  factory $ExamResultDataCopyWith(
    ExamResultData value,
    $Res Function(ExamResultData) then,
  ) = _$ExamResultDataCopyWithImpl<$Res, ExamResultData>;
  @useResult
  $Res call({
    int sessionId,
    int totalQuestions,
    int correctCount,
    int totalTimeSpent,
    int timeLimit,
    double accuracy,
    String examType,
    int? year,
    DateTime completedAt,
  });
}

/// @nodoc
class _$ExamResultDataCopyWithImpl<$Res, $Val extends ExamResultData>
    implements $ExamResultDataCopyWith<$Res> {
  _$ExamResultDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExamResultData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? totalQuestions = null,
    Object? correctCount = null,
    Object? totalTimeSpent = null,
    Object? timeLimit = null,
    Object? accuracy = null,
    Object? examType = null,
    Object? year = freezed,
    Object? completedAt = null,
  }) {
    return _then(
      _value.copyWith(
            sessionId: null == sessionId
                ? _value.sessionId
                : sessionId // ignore: cast_nullable_to_non_nullable
                      as int,
            totalQuestions: null == totalQuestions
                ? _value.totalQuestions
                : totalQuestions // ignore: cast_nullable_to_non_nullable
                      as int,
            correctCount: null == correctCount
                ? _value.correctCount
                : correctCount // ignore: cast_nullable_to_non_nullable
                      as int,
            totalTimeSpent: null == totalTimeSpent
                ? _value.totalTimeSpent
                : totalTimeSpent // ignore: cast_nullable_to_non_nullable
                      as int,
            timeLimit: null == timeLimit
                ? _value.timeLimit
                : timeLimit // ignore: cast_nullable_to_non_nullable
                      as int,
            accuracy: null == accuracy
                ? _value.accuracy
                : accuracy // ignore: cast_nullable_to_non_nullable
                      as double,
            examType: null == examType
                ? _value.examType
                : examType // ignore: cast_nullable_to_non_nullable
                      as String,
            year: freezed == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as int?,
            completedAt: null == completedAt
                ? _value.completedAt
                : completedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExamResultDataImplCopyWith<$Res>
    implements $ExamResultDataCopyWith<$Res> {
  factory _$$ExamResultDataImplCopyWith(
    _$ExamResultDataImpl value,
    $Res Function(_$ExamResultDataImpl) then,
  ) = __$$ExamResultDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int sessionId,
    int totalQuestions,
    int correctCount,
    int totalTimeSpent,
    int timeLimit,
    double accuracy,
    String examType,
    int? year,
    DateTime completedAt,
  });
}

/// @nodoc
class __$$ExamResultDataImplCopyWithImpl<$Res>
    extends _$ExamResultDataCopyWithImpl<$Res, _$ExamResultDataImpl>
    implements _$$ExamResultDataImplCopyWith<$Res> {
  __$$ExamResultDataImplCopyWithImpl(
    _$ExamResultDataImpl _value,
    $Res Function(_$ExamResultDataImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExamResultData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? totalQuestions = null,
    Object? correctCount = null,
    Object? totalTimeSpent = null,
    Object? timeLimit = null,
    Object? accuracy = null,
    Object? examType = null,
    Object? year = freezed,
    Object? completedAt = null,
  }) {
    return _then(
      _$ExamResultDataImpl(
        sessionId: null == sessionId
            ? _value.sessionId
            : sessionId // ignore: cast_nullable_to_non_nullable
                  as int,
        totalQuestions: null == totalQuestions
            ? _value.totalQuestions
            : totalQuestions // ignore: cast_nullable_to_non_nullable
                  as int,
        correctCount: null == correctCount
            ? _value.correctCount
            : correctCount // ignore: cast_nullable_to_non_nullable
                  as int,
        totalTimeSpent: null == totalTimeSpent
            ? _value.totalTimeSpent
            : totalTimeSpent // ignore: cast_nullable_to_non_nullable
                  as int,
        timeLimit: null == timeLimit
            ? _value.timeLimit
            : timeLimit // ignore: cast_nullable_to_non_nullable
                  as int,
        accuracy: null == accuracy
            ? _value.accuracy
            : accuracy // ignore: cast_nullable_to_non_nullable
                  as double,
        examType: null == examType
            ? _value.examType
            : examType // ignore: cast_nullable_to_non_nullable
                  as String,
        year: freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int?,
        completedAt: null == completedAt
            ? _value.completedAt
            : completedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$ExamResultDataImpl implements _ExamResultData {
  const _$ExamResultDataImpl({
    required this.sessionId,
    required this.totalQuestions,
    required this.correctCount,
    required this.totalTimeSpent,
    required this.timeLimit,
    required this.accuracy,
    required this.examType,
    this.year,
    required this.completedAt,
  });

  @override
  final int sessionId;
  @override
  final int totalQuestions;
  @override
  final int correctCount;
  @override
  final int totalTimeSpent;
  @override
  final int timeLimit;
  @override
  final double accuracy;
  @override
  final String examType;
  @override
  final int? year;
  @override
  final DateTime completedAt;

  @override
  String toString() {
    return 'ExamResultData(sessionId: $sessionId, totalQuestions: $totalQuestions, correctCount: $correctCount, totalTimeSpent: $totalTimeSpent, timeLimit: $timeLimit, accuracy: $accuracy, examType: $examType, year: $year, completedAt: $completedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExamResultDataImpl &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.totalQuestions, totalQuestions) ||
                other.totalQuestions == totalQuestions) &&
            (identical(other.correctCount, correctCount) ||
                other.correctCount == correctCount) &&
            (identical(other.totalTimeSpent, totalTimeSpent) ||
                other.totalTimeSpent == totalTimeSpent) &&
            (identical(other.timeLimit, timeLimit) ||
                other.timeLimit == timeLimit) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.examType, examType) ||
                other.examType == examType) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    sessionId,
    totalQuestions,
    correctCount,
    totalTimeSpent,
    timeLimit,
    accuracy,
    examType,
    year,
    completedAt,
  );

  /// Create a copy of ExamResultData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExamResultDataImplCopyWith<_$ExamResultDataImpl> get copyWith =>
      __$$ExamResultDataImplCopyWithImpl<_$ExamResultDataImpl>(
        this,
        _$identity,
      );
}

abstract class _ExamResultData implements ExamResultData {
  const factory _ExamResultData({
    required final int sessionId,
    required final int totalQuestions,
    required final int correctCount,
    required final int totalTimeSpent,
    required final int timeLimit,
    required final double accuracy,
    required final String examType,
    final int? year,
    required final DateTime completedAt,
  }) = _$ExamResultDataImpl;

  @override
  int get sessionId;
  @override
  int get totalQuestions;
  @override
  int get correctCount;
  @override
  int get totalTimeSpent;
  @override
  int get timeLimit;
  @override
  double get accuracy;
  @override
  String get examType;
  @override
  int? get year;
  @override
  DateTime get completedAt;

  /// Create a copy of ExamResultData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExamResultDataImplCopyWith<_$ExamResultDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
