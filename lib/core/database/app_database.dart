// 应用数据库主类
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'tables/questions.dart';
import 'tables/case_sub_questions.dart';
import 'tables/answer_records.dart';
import 'tables/favorites.dart';
import 'tables/exam_sessions.dart';
import 'tables/sync_meta.dart';
import 'daos/question_dao.dart';
import 'daos/answer_record_dao.dart';
import 'daos/favorite_dao.dart';
import 'daos/exam_session_dao.dart';
import 'daos/sync_meta_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Questions,
    CaseSubQuestions,
    AnswerRecords,
    Favorites,
    ExamSessions,
    SyncMeta,
  ],
  daos: [
    QuestionDao,
    AnswerRecordDao,
    FavoriteDao,
    ExamSessionDao,
    SyncMetaDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'softexam');
  }

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },
      onUpgrade: (Migrator m, int from, int to) async {
        // 后续版本迁移逻辑
      },
    );
  }
}
