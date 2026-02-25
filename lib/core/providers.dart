// 全局 Provider 定义
// @author liusheng
// @date 2026-02-25
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'database/app_database.dart';

/// 数据库 Provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

/// SharedPreferences Provider
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('需要在 main.dart 中 override');
});

/// 主题模式 Provider
final themeModeProvider = StateProvider<ThemeModeSetting>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final value = prefs.getString('theme_mode') ?? 'system';
  return ThemeModeSetting.fromString(value);
});

enum ThemeModeSetting {
  light,
  dark,
  system;

  static ThemeModeSetting fromString(String value) {
    switch (value) {
      case 'light':
        return ThemeModeSetting.light;
      case 'dark':
        return ThemeModeSetting.dark;
      default:
        return ThemeModeSetting.system;
    }
  }
}
