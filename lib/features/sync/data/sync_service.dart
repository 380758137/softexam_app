// 题库同步服务
// @author liusheng
// @date 2026-02-25
import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/database/daos/sync_meta_dao.dart';

/// 同步结果
class SyncResult {
  final bool success;
  final int newVersion;
  final int addedCount;
  final int updatedCount;
  final int deletedCount;
  final String? errorMessage;

  const SyncResult({
    required this.success,
    this.newVersion = 0,
    this.addedCount = 0,
    this.updatedCount = 0,
    this.deletedCount = 0,
    this.errorMessage,
  });

  /// 创建成功结果
  factory SyncResult.success({
    required int newVersion,
    int addedCount = 0,
    int updatedCount = 0,
    int deletedCount = 0,
  }) {
    return SyncResult(
      success: true,
      newVersion: newVersion,
      addedCount: addedCount,
      updatedCount: updatedCount,
      deletedCount: deletedCount,
    );
  }

  /// 创建失败结果
  factory SyncResult.failure(String message) {
    return SyncResult(success: false, errorMessage: message);
  }

  /// 无需更新
  factory SyncResult.upToDate() {
    return const SyncResult(success: true);
  }

  bool get hasChanges => addedCount > 0 || updatedCount > 0 || deletedCount > 0;
}

/// 题库同步服务
class SyncService {
  final SyncMetaDao _syncMetaDao;
  final Dio _dio;

  SyncService({
    required SyncMetaDao syncMetaDao,
    Dio? dio,
  })  : _syncMetaDao = syncMetaDao,
        _dio = dio ?? ApiClient.instance;

  /// 检查并执行同步
  Future<SyncResult> checkAndSync({
    String subject = AppConstants.subjectSoftwareDesigner,
  }) async {
    try {
      final localVersion = await _syncMetaDao.getLocalVersion(subject);

      // 请求服务器检查是否有更新
      final response = await _dio.get(
        '/api/sync/check',
        queryParameters: {
          'subject': subject,
          'version': localVersion,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final remoteVersion = data['version'] as int? ?? localVersion;

      if (remoteVersion <= localVersion) {
        return SyncResult.upToDate();
      }

      // 下载增量数据
      final deltaResponse = await _dio.get(
        '/api/sync/delta',
        queryParameters: {
          'subject': subject,
          'fromVersion': localVersion,
          'toVersion': remoteVersion,
        },
      );

      final delta = deltaResponse.data as Map<String, dynamic>;
      final added = delta['added'] as List? ?? [];
      final updated = delta['updated'] as List? ?? [];
      final deleted = delta['deleted'] as List? ?? [];

      // TODO: 将增量数据写入本地数据库

      // 更新本地版本号
      await _syncMetaDao.updateVersion(subject, remoteVersion);

      return SyncResult.success(
        newVersion: remoteVersion,
        addedCount: added.length,
        updatedCount: updated.length,
        deletedCount: deleted.length,
      );
    } on DioException catch (e) {
      return SyncResult.failure('网络错误: ${e.message}');
    } catch (e) {
      return SyncResult.failure('同步失败: $e');
    }
  }
}
