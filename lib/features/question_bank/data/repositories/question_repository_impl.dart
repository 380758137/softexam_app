// 题库仓库实现
// @author liusheng
// @date 2026-02-25
import 'dart:convert';
import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/daos/question_dao.dart';
import '../../../../core/database/daos/answer_record_dao.dart';
import '../../domain/models/question_model.dart';
import '../../domain/models/answer_record_model.dart';
import '../../domain/repositories/question_repository.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final QuestionDao _questionDao;
  final AnswerRecordDao _answerRecordDao;

  QuestionRepositoryImpl(this._questionDao, this._answerRecordDao);

  @override
  Future<List<QuestionModel>> getQuestionsByYear(
      int year, String session) async {
    final questions = await _questionDao.getQuestionsByYear(year, session);
    final result = <QuestionModel>[];
    for (final q in questions) {
      result.add(await _mapToModel(q));
    }
    return result;
  }

  @override
  Future<QuestionModel?> getQuestionById(int id) async {
    final q = await _questionDao.getQuestionById(id);
    if (q == null) return null;
    return _mapToModel(q);
  }

  @override
  Future<List<QuestionModel>> getQuestionsByTag(String tag) async {
    final questions = await _questionDao.getQuestionsByTag(tag);
    final result = <QuestionModel>[];
    for (final q in questions) {
      result.add(await _mapToModel(q));
    }
    return result;
  }

  @override
  Future<List<QuestionModel>> getRandomQuestions(
      String session, int count) async {
    final questions = await _questionDao.getRandomQuestions(session, count);
    final result = <QuestionModel>[];
    for (final q in questions) {
      result.add(await _mapToModel(q));
    }
    return result;
  }

  @override
  Future<List<int>> getAvailableYears() {
    return _questionDao.getAvailableYears();
  }

  @override
  Future<int> getQuestionCount({String? session, int? year}) {
    return _questionDao.getQuestionCount(session: session, year: year);
  }

  @override
  Future<List<String>> getAllTags() {
    return _questionDao.getAllTags();
  }

  @override
  Future<void> saveAnswerRecord(AnswerRecordModel record) async {
    await _answerRecordDao.insertRecord(
      AnswerRecordsCompanion.insert(
        questionId: record.questionId,
        userAnswer: record.userAnswer,
        isCorrect: record.isCorrect,
        timeSpent: Value(record.timeSpent),
        source: record.source,
        examSessionId: Value(record.examSessionId),
      ),
    );
  }

  @override
  Future<List<int>> getWrongQuestionIds() {
    return _answerRecordDao.getWrongQuestionIds();
  }

  Future<QuestionModel> _mapToModel(Question q) async {
    final tags = _parseTags(q.tags);
    if (q.type == 'case') {
      final subs = await _questionDao.getSubQuestions(q.id);
      return QuestionModel.caseAnalysis(
        id: q.id,
        subject: q.subject,
        session: q.session,
        year: q.year,
        month: q.month,
        questionNumber: q.questionNumber,
        tags: tags,
        content: q.content,
        answer: q.answer,
        explanation: q.explanation,
        difficulty: q.difficulty,
        subQuestions: subs
            .map((s) => SubQuestion(
                  subNumber: s.subNumber,
                  content: s.content,
                  answer: s.answer,
                  score: s.score,
                ))
            .toList(),
      );
    }
    return QuestionModel.choice(
      id: q.id,
      subject: q.subject,
      session: q.session,
      year: q.year,
      month: q.month,
      questionNumber: q.questionNumber,
      tags: tags,
      content: q.content,
      options: _parseOptions(q.options),
      answer: q.answer,
      explanation: q.explanation,
      difficulty: q.difficulty,
    );
  }

  List<String> _parseTags(String tagsJson) {
    try {
      final list = jsonDecode(tagsJson) as List;
      return list.cast<String>();
    } catch (_) {
      return [];
    }
  }

  Map<String, String> _parseOptions(String? optionsJson) {
    if (optionsJson == null) return {};
    try {
      final map = jsonDecode(optionsJson) as Map<String, dynamic>;
      return map.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }
}
