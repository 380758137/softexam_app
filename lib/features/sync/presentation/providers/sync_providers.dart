// 同步相关 Providers
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/sync_meta_dao.dart';
import '../../data/sync_service.dart';

/// SyncMetaDao Provider
final syncMetaDaoProvider = Provider<SyncMetaDao>((ref) {
  final db = ref.watch(databaseProvider);
  return SyncMetaDao(db);
});

/// SyncService Provider
final syncServiceProvider = Provider<SyncService>((ref) {
  final syncMetaDao = ref.watch(syncMetaDaoProvider);
  return SyncService(syncMetaDao: syncMetaDao);
});

/// 同步状态
final syncStatusProvider = StateProvider<SyncStatus>((ref) {
  return SyncStatus.idle;
});

/// 同步状态枚举
enum SyncStatus {
  idle,
  checking,
  syncing,
  success,
  error,
}
