// 同步元数据数据访问对象
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/sync_meta.dart';

part 'sync_meta_dao.g.dart';

@DriftAccessor(tables: [SyncMeta])
class SyncMetaDao extends DatabaseAccessor<AppDatabase>
    with _$SyncMetaDaoMixin {
  SyncMetaDao(super.db);

  /// 获取本地版本号
  Future<int> getLocalVersion(String subject) async {
    final row = await (select(syncMeta)
          ..where((t) => t.subject.equals(subject)))
        .getSingleOrNull();
    return row?.localVersion ?? 0;
  }

  /// 更新本地版本号
  Future<void> updateVersion(String subject, int version) async {
    final existing = await (select(syncMeta)
          ..where((t) => t.subject.equals(subject)))
        .getSingleOrNull();
    if (existing != null) {
      await (update(syncMeta)..where((t) => t.subject.equals(subject))).write(
        SyncMetaCompanion(
          localVersion: Value(version),
          lastSyncAt: Value(DateTime.now()),
        ),
      );
    } else {
      await into(syncMeta).insert(
        SyncMetaCompanion.insert(
          subject: subject,
          localVersion: Value(version),
          lastSyncAt: Value(DateTime.now()),
        ),
      );
    }
  }
}
