// 题库 Providers
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/question_dao.dart';
import '../../../../core/database/daos/answer_record_dao.dart';
import '../../data/repositories/question_repository_impl.dart';
import '../../domain/repositories/question_repository.dart';
import '../../domain/models/question_model.dart';

final questionRepositoryProvider = Provider<QuestionRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return QuestionRepositoryImpl(
    QuestionDao(db),
    AnswerRecordDao(db),
  );
});

final availableYearsProvider = FutureProvider<List<int>>((ref) {
  final repo = ref.watch(questionRepositoryProvider);
  return repo.getAvailableYears();
});

final allTagsProvider = FutureProvider<List<String>>((ref) {
  final repo = ref.watch(questionRepositoryProvider);
  return repo.getAllTags();
});

final questionsByYearProvider =
    FutureProvider.family<List<QuestionModel>, ({int year, String session})>(
        (ref, params) {
  final repo = ref.watch(questionRepositoryProvider);
  return repo.getQuestionsByYear(params.year, params.session);
});

final questionCountProvider =
    FutureProvider.family<int, ({String? session, int? year})>((ref, params) {
  final repo = ref.watch(questionRepositoryProvider);
  return repo.getQuestionCount(session: params.session, year: params.year);
});

final wrongQuestionIdsProvider = FutureProvider<List<int>>((ref) {
  final repo = ref.watch(questionRepositoryProvider);
  return repo.getWrongQuestionIds();
});
