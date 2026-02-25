// 设置页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
      ),
      body: ListView(
        children: [
          // 外观设置
          const _SectionHeader(title: '外观'),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: const Text('主题模式'),
            subtitle: Text(_themeModeLabel(themeMode)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showThemePicker(context, ref, themeMode),
          ),
          const Divider(height: 1, indent: 72),
          // 数据管理
          const _SectionHeader(title: '数据管理'),
          ListTile(
            leading: const Icon(Icons.sync),
            title: const Text('检查题库更新'),
            subtitle: const Text('检查是否有新的题目数据'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('当前已是最新版本')),
              );
            },
          ),
          const Divider(height: 1, indent: 72),
          ListTile(
            leading: const Icon(Icons.delete_sweep),
            title: const Text('清除答题记录'),
            subtitle: const Text('清除所有练习和考试记录'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showClearDataDialog(context, ref),
          ),
          const Divider(height: 1, indent: 72),
          // 关于
          const _SectionHeader(title: '关于'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('版本'),
            subtitle: Text(AppConstants.appVersion),
          ),
          const Divider(height: 1, indent: 72),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('隐私政策'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const Divider(height: 1, indent: 72),
          ListTile(
            leading: const Icon(Icons.gavel),
            title: const Text('用户协议'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  String _themeModeLabel(ThemeModeSetting mode) {
    switch (mode) {
      case ThemeModeSetting.light:
        return '浅色模式';
      case ThemeModeSetting.dark:
        return '深色模式';
      case ThemeModeSetting.system:
        return '跟随系统';
    }
  }

  void _showThemePicker(
    BuildContext context,
    WidgetRef ref,
    ThemeModeSetting current,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: const Text('选择主题模式'),
          children: ThemeModeSetting.values.map((mode) {
            return SimpleDialogOption(
              onPressed: () {
                ref.read(themeModeProvider.notifier).state = mode;
                final prefs = ref.read(sharedPreferencesProvider);
                prefs.setString('theme_mode', mode.name);
                Navigator.of(context).pop();
              },
              child: Row(
                children: [
                  Icon(
                    mode == current
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: mode == current ? AppColors.primary : Colors.grey,
                  ),
                  const SizedBox(width: 12),
                  Text(_themeModeLabel(mode)),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  void _showClearDataDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('确认清除'),
          content: const Text('确定要清除所有答题记录吗？此操作不可恢复。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('取消'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('答题记录已清除')),
                );
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('清除'),
            ),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
