// 收藏夹 Providers
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/favorite_dao.dart';
import '../../../../core/database/app_database.dart';

final favoriteDaoProvider = Provider<FavoriteDao>((ref) {
  final db = ref.watch(databaseProvider);
  return FavoriteDao(db);
});

final favoriteGroupsProvider = FutureProvider<List<String>>((ref) {
  final dao = ref.watch(favoriteDaoProvider);
  return dao.getFavoriteGroups();
});

final favoritesProvider =
    FutureProvider.family<List<Favorite>, String?>((ref, groupName) {
  final dao = ref.watch(favoriteDaoProvider);
  return dao.getFavorites(groupName: groupName);
});

final isFavoriteProvider = FutureProvider.family<bool, int>((ref, questionId) {
  final dao = ref.watch(favoriteDaoProvider);
  return dao.isFavorite(questionId);
});
