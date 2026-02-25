// 题目数据访问对象
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/questions.dart';
import '../tables/case_sub_questions.dart';

part 'question_dao.g.dart';

@DriftAccessor(tables: [Questions, CaseSubQuestions])
class QuestionDao extends DatabaseAccessor<AppDatabase>
    with _$QuestionDaoMixin {
  QuestionDao(super.db);

  /// 按年份获取题目列表
  Future<List<Question>> getQuestionsByYear(int year, String session) {
    return (select(questions)
          ..where((t) => t.year.equals(year) & t.session.equals(session))
          ..orderBy([(t) => OrderingTerm.asc(t.questionNumber)]))
        .get();
  }

  /// 按 ID 获取题目
  Future<Question?> getQuestionById(int id) {
    return (select(questions)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  /// 按标签搜索题目
  Future<List<Question>> getQuestionsByTag(String tag) {
    return (select(questions)
          ..where((t) => t.tags.like('%$tag%')))
        .get();
  }

  /// 获取随机题目
  Future<List<Question>> getRandomQuestions(
      String session, int count) {
    return (select(questions)
          ..where((t) => t.session.equals(session))
          ..orderBy([(t) => OrderingTerm.random()])
          ..limit(count))
        .get();
  }

  /// 获取所有可用年份
  Future<List<int>> getAvailableYears() async {
    final query = selectOnly(questions, distinct: true)
      ..addColumns([questions.year])
      ..orderBy([OrderingTerm.desc(questions.year)]);
    final rows = await query.get();
    return rows.map((row) => row.read(questions.year)!).toList();
  }

  /// 获取题目总数
  Future<int> getQuestionCount({String? session, int? year}) {
    final query = selectOnly(questions)..addColumns([questions.id.count()]);
    if (session != null) {
      query.where(questions.session.equals(session));
    }
    if (year != null) {
      query.where(questions.year.equals(year));
    }
    return query.map((row) => row.read(questions.id.count())!).getSingle();
  }

  /// 获取案例子题
  Future<List<CaseSubQuestion>> getSubQuestions(int parentId) {
    return (select(caseSubQuestions)
          ..where((t) => t.parentQuestionId.equals(parentId))
          ..orderBy([(t) => OrderingTerm.asc(t.subNumber)]))
        .get();
  }

  /// 获取所有标签
  Future<List<String>> getAllTags() async {
    final query = selectOnly(questions)..addColumns([questions.tags]);
    final rows = await query.get();
    final tagSet = <String>{};
    for (final row in rows) {
      final tagsJson = row.read(questions.tags);
      if (tagsJson != null && tagsJson != '[]') {
        final cleaned = tagsJson.replaceAll('[', '').replaceAll(']', '').replaceAll('"', '');
        for (final tag in cleaned.split(',')) {
          final trimmed = tag.trim();
          if (trimmed.isNotEmpty) {
            tagSet.add(trimmed);
          }
        }
      }
    }
    return tagSet.toList()..sort();
  }
}
