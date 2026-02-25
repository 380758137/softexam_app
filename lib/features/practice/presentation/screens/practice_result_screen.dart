// 练习结果页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';

class PracticeResultScreen extends StatelessWidget {
  final int correctCount;
  final int totalCount;
  final int timeSpent;

  const PracticeResultScreen({
    super.key,
    required this.correctCount,
    required this.totalCount,
    required this.timeSpent,
  });

  @override
  Widget build(BuildContext context) {
    final accuracy = totalCount > 0 ? correctCount / totalCount : 0.0;
    final minutes = timeSpent ~/ 60;
    final seconds = timeSpent % 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('练习结果'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 24),
            // 正确率圆环
            SizedBox(
              width: 180,
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: accuracy,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation(
                        accuracy >= 0.6 ? AppColors.correct : AppColors.wrong,
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${(accuracy * 100).toStringAsFixed(1)}%',
                        style:
                            Theme.of(context).textTheme.headlineLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: accuracy >= 0.6
                                      ? AppColors.correct
                                      : AppColors.wrong,
                                ),
                      ),
                      Text(
                        '正确率',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // 统计卡片
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.check_circle,
                    iconColor: AppColors.correct,
                    label: '正确',
                    value: '$correctCount',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.cancel,
                    iconColor: AppColors.wrong,
                    label: '错误',
                    value: '${totalCount - correctCount}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.timer,
                    iconColor: AppColors.marked,
                    label: '用时',
                    value: '${minutes}m${seconds}s',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // 评语
            AppCard(
              child: Column(
                children: [
                  Icon(
                    accuracy >= 0.8
                        ? Icons.emoji_events
                        : accuracy >= 0.6
                            ? Icons.thumb_up
                            : Icons.trending_up,
                    size: 48,
                    color: accuracy >= 0.6 ? AppColors.favorite : AppColors.marked,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    accuracy >= 0.8
                        ? '表现优秀！继续保持！'
                        : accuracy >= 0.6
                            ? '不错！还有提升空间'
                            : '加油！多练习就能进步',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // 操作按钮
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => context.pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('返回'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
          ),
        ],
      ),
    );
  }
}
