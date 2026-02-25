// 个人中心页面（底部导航"我的"Tab）
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../statistics/presentation/providers/statistics_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayCount = ref.watch(todayAnswerCountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('我的'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 用户信息卡片
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.person, size: 36, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '软考学习者',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '今日已做 ${todayCount.valueOrNull ?? 0} 题',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white70,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // 功能列表
          const _SectionTitle(title: '学习工具'),
          const SizedBox(height: 8),
          _MenuItem(
            icon: Icons.bookmark,
            iconColor: AppColors.favorite,
            title: '我的收藏',
            onTap: () => context.push(RoutePaths.favorites),
          ),
          _MenuItem(
            icon: Icons.error_outline,
            iconColor: AppColors.wrong,
            title: '错题本',
            onTap: () => context.go(RoutePaths.wrongBook),
          ),
          _MenuItem(
            icon: Icons.bar_chart,
            iconColor: AppColors.marked,
            title: '学习统计',
            onTap: () => context.go(RoutePaths.statistics),
          ),
          const SizedBox(height: 16),
          const _SectionTitle(title: '通用'),
          const SizedBox(height: 8),
          _MenuItem(
            icon: Icons.settings,
            iconColor: Colors.grey,
            title: '设置',
            onTap: () => context.push(RoutePaths.settings),
          ),
          _MenuItem(
            icon: Icons.info_outline,
            iconColor: Colors.grey,
            title: '关于',
            subtitle: '${AppConstants.appName} v${AppConstants.appVersion}',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 4),
      child: ListTile(
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor, size: 20),
        ),
        title: Text(title),
        subtitle: subtitle != null
            ? Text(subtitle!, style: const TextStyle(fontSize: 12))
            : null,
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
