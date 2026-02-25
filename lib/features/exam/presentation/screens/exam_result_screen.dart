// 考试结果页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/exam_session_dao.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/theme/app_colors.dart';

class ExamResultScreen extends ConsumerWidget {
  final int sessionId;

  const ExamResultScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.watch(databaseProvider);
    final examSessionDao = ExamSessionDao(db);

    return Scaffold(
      appBar: AppBar(
        title: const Text('考试成绩'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: FutureBuilder(
        future: examSessionDao.getSession(sessionId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const LoadingWidget(message: '加载成绩...');
          }
          final session = snapshot.data!;
          final accuracy = session.totalQuestions > 0
              ? session.correctCount / session.totalQuestions
              : 0.0;
          final passed = accuracy >= 0.6;
          final minutes = session.totalTimeSpent ~/ 60;
          final seconds = session.totalTimeSpent % 60;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                // 通过/未通过标识
                Icon(
                  passed ? Icons.emoji_events : Icons.sentiment_dissatisfied,
                  size: 80,
                  color: passed ? AppColors.favorite : AppColors.wrong,
                ),
                const SizedBox(height: 16),
                Text(
                  passed ? '恭喜通过！' : '未达标',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: passed ? AppColors.correct : AppColors.wrong,
                      ),
                ),
                const SizedBox(height: 32),
                // 成绩卡
                AppCard(
                  child: Column(
                    children: [
                      _ResultRow(
                        label: '得分',
                        value: '${session.correctCount}/${session.totalQuestions}',
                        valueColor: passed ? AppColors.correct : AppColors.wrong,
                      ),
                      const Divider(height: 24),
                      _ResultRow(
                        label: '正确率',
                        value: '${(accuracy * 100).toStringAsFixed(1)}%',
                        valueColor: passed ? AppColors.correct : AppColors.wrong,
                      ),
                      const Divider(height: 24),
                      _ResultRow(
                        label: '用时',
                        value: '$minutes分$seconds秒',
                      ),
                      const Divider(height: 24),
                      _ResultRow(
                        label: '考试类型',
                        value: session.examType == 'morning' ? '上午题' : '下午题',
                      ),
                      if (session.year != null) ...[
                        const Divider(height: 24),
                        _ResultRow(
                          label: '年份',
                          value: '${session.year}年',
                        ),
                      ],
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
          );
        },
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _ResultRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: valueColor,
              ),
        ),
      ],
    );
  }
}
