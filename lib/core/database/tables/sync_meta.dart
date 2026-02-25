// 同步版本表定义
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';

class SyncMeta extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get subject => text()();
  IntColumn get localVersion => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSyncAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {subject},
      ];
}
