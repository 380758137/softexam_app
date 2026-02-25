// 统计页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/statistics_providers.dart';

class StatisticsScreen extends ConsumerWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('学习统计'),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _TodaySummary(),
            SizedBox(height: 16),
            _AccuracyTrendChart(),
            SizedBox(height: 16),
            _StudyCalendar(),
            SizedBox(height: 16),
            _ExamHistory(),
          ],
        ),
      ),
    );
  }
}

class _TodaySummary extends ConsumerWidget {
  const _TodaySummary();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countAsync = ref.watch(todayAnswerCountProvider);
    final accuracyAsync = ref.watch(todayAccuracyProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '今日概况',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatItem(
                  icon: Icons.assignment,
                  iconColor: AppColors.primary,
                  label: '答题数',
                  value: countAsync.valueOrNull?.toString() ?? '-',
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.grey.shade300,
              ),
              Expanded(
                child: _StatItem(
                  icon: Icons.check_circle,
                  iconColor: AppColors.correct,
                  label: '正确率',
                  value: accuracyAsync.maybeWhen(
                    data: (v) => '${(v * 100).toStringAsFixed(1)}%',
                    orElse: () => '-',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _StatItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey,
              ),
        ),
      ],
    );
  }
}

class _AccuracyTrendChart extends ConsumerWidget {
  const _AccuracyTrendChart();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dailyStatsProvider(14));

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '正确率趋势（近14天）',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          statsAsync.when(
            loading: () => const SizedBox(
              height: 200,
              child: LoadingWidget(),
            ),
            error: (_, _) => const SizedBox(
              height: 200,
              child: Center(child: Text('加载失败')),
            ),
            data: (stats) {
              if (stats.every((s) => s.total == 0)) {
                return const SizedBox(
                  height: 200,
                  child: Center(
                    child: Text('暂无数据', style: TextStyle(color: Colors.grey)),
                  ),
                );
              }
              return SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              '${(value * 100).toInt()}%',
                              style: const TextStyle(fontSize: 10),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();
                            if (index < 0 || index >= stats.length) {
                              return const SizedBox.shrink();
                            }
                            if (index % 3 != 0) {
                              return const SizedBox.shrink();
                            }
                            final d = stats[index].date;
                            return Text(
                              '${d.month}/${d.day}',
                              style: const TextStyle(fontSize: 10),
                            );
                          },
                        ),
                      ),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    minY: 0,
                    maxY: 1,
                    lineBarsData: [
                      LineChartBarData(
                        spots: stats.asMap().entries.map((e) {
                          return FlSpot(
                              e.key.toDouble(), e.value.accuracy);
                        }).toList(),
                        isCurved: true,
                        color: AppColors.primary,
                        barWidth: 2,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, bar, index) {
                            return FlDotCirclePainter(
                              radius: 3,
                              color: AppColors.primary,
                              strokeColor: Colors.white,
                              strokeWidth: 1,
                            );
                          },
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppColors.primary.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StudyCalendar extends ConsumerWidget {
  const _StudyCalendar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dailyStatsProvider(30));

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '学习日历（近30天）',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          statsAsync.when(
            loading: () => const LoadingWidget(),
            error: (_, _) => const Text('加载失败'),
            data: (stats) {
              return Wrap(
                spacing: 4,
                runSpacing: 4,
                children: stats.map((s) {
                  final intensity = s.total > 0
                      ? (s.total / 50).clamp(0.2, 1.0)
                      : 0.0;
                  return Tooltip(
                    message:
                        '${s.date.month}/${s.date.day}: ${s.total}题, 正确率${(s.accuracy * 100).toStringAsFixed(0)}%',
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: s.total > 0
                            ? AppColors.correct.withValues(alpha: intensity)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text('少', style: TextStyle(fontSize: 10, color: Colors.grey)),
              const SizedBox(width: 4),
              ...List.generate(4, (i) {
                return Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(right: 2),
                  decoration: BoxDecoration(
                    color: AppColors.correct.withValues(alpha: 0.25 * (i + 1)),
                    borderRadius: BorderRadius.circular(2),
                  ),
                );
              }),
              const SizedBox(width: 4),
              const Text('多', style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExamHistory extends ConsumerWidget {
  const _ExamHistory();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final examsAsync = ref.watch(completedExamsProvider);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '考试记录',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          examsAsync.when(
            loading: () => const LoadingWidget(),
            error: (_, _) => const Text('加载失败'),
            data: (exams) {
              if (exams.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child:
                        Text('暂无考试记录', style: TextStyle(color: Colors.grey)),
                  ),
                );
              }
              return Column(
                children: exams.take(5).map((exam) {
                  final accuracy = exam.totalQuestions > 0
                      ? exam.correctCount / exam.totalQuestions
                      : 0.0;
                  final passed = accuracy >= 0.6;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor:
                          passed ? AppColors.correctLight : AppColors.wrongLight,
                      child: Icon(
                        passed ? Icons.check : Icons.close,
                        color: passed ? AppColors.correct : AppColors.wrong,
                      ),
                    ),
                    title: Text(
                      '${exam.examType == 'morning' ? '上午题' : '下午题'}${exam.year != null ? ' · ${exam.year}年' : ''}',
                    ),
                    subtitle: Text(
                      '${exam.correctCount}/${exam.totalQuestions} · ${(accuracy * 100).toStringAsFixed(1)}%',
                    ),
                    trailing: Text(
                      _formatDate(exam.completedAt),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return '';
    return '${dt.month}/${dt.day}';
  }
}
