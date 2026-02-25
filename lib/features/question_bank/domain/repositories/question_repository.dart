// 题库仓库接口
// @author liusheng
// @date 2026-02-25
import '../models/question_model.dart';
import '../models/answer_record_model.dart';

abstract class QuestionRepository {
  Future<List<QuestionModel>> getQuestionsByYear(int year, String session);
  Future<QuestionModel?> getQuestionById(int id);
  Future<List<QuestionModel>> getQuestionsByTag(String tag);
  Future<List<QuestionModel>> getRandomQuestions(String session, int count);
  Future<List<int>> getAvailableYears();
  Future<int> getQuestionCount({String? session, int? year});
  Future<List<String>> getAllTags();
  Future<void> saveAnswerRecord(AnswerRecordModel record);
  Future<List<int>> getWrongQuestionIds();
}
