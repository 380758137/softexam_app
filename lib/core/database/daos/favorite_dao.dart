// 收藏数据访问对象
// @author liusheng
// @date 2026-02-25
import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/favorites.dart';
import '../tables/questions.dart';

part 'favorite_dao.g.dart';

@DriftAccessor(tables: [Favorites, Questions])
class FavoriteDao extends DatabaseAccessor<AppDatabase>
    with _$FavoriteDaoMixin {
  FavoriteDao(super.db);

  /// 添加收藏
  Future<int> addFavorite(int questionId, {String groupName = '默认'}) {
    return into(favorites).insert(
      FavoritesCompanion.insert(
        questionId: questionId,
        groupName: Value(groupName),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// 移除收藏
  Future<int> removeFavorite(int questionId, {String? groupName}) {
    final query = delete(favorites)
      ..where((t) => t.questionId.equals(questionId));
    if (groupName != null) {
      query.where((t) => t.groupName.equals(groupName));
    }
    return query.go();
  }

  /// 检查是否已收藏
  Future<bool> isFavorite(int questionId) async {
    final query = selectOnly(favorites)
      ..addColumns([favorites.id.count()])
      ..where(favorites.questionId.equals(questionId));
    final count =
        await query.map((row) => row.read(favorites.id.count())!).getSingle();
    return count > 0;
  }

  /// 获取收藏列表
  Future<List<Favorite>> getFavorites({String? groupName}) {
    final query = select(favorites)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (groupName != null) {
      query.where((t) => t.groupName.equals(groupName));
    }
    return query.get();
  }

  /// 获取收藏分组
  Future<List<String>> getFavoriteGroups() async {
    final query = selectOnly(favorites, distinct: true)
      ..addColumns([favorites.groupName]);
    final rows = await query.get();
    return rows.map((row) => row.read(favorites.groupName)!).toList();
  }

  /// 获取某分组下的收藏数量
  Future<int> getGroupCount(String groupName) async {
    final query = selectOnly(favorites)
      ..addColumns([favorites.id.count()])
      ..where(favorites.groupName.equals(groupName));
    return query.map((row) => row.read(favorites.id.count())!).getSingle();
  }
}
