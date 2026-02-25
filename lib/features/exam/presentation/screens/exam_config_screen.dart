// 模拟考试配置页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/providers.dart';
import '../../../../core/database/daos/exam_session_dao.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../question_bank/presentation/providers/question_providers.dart';

class ExamConfigScreen extends ConsumerStatefulWidget {
  const ExamConfigScreen({super.key});

  @override
  ConsumerState<ExamConfigScreen> createState() => _ExamConfigScreenState();
}

class _ExamConfigScreenState extends ConsumerState<ExamConfigScreen> {
  String _examType = 'morning';
  int? _selectedYear;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('模拟考试'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 考试类型
          Text(
            '考试类型',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _ExamTypeCard(
                  title: '上午题',
                  subtitle: '75道选择题 · 150分钟',
                  icon: Icons.wb_sunny,
                  isSelected: _examType == 'morning',
                  onTap: () => setState(() => _examType = 'morning'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ExamTypeCard(
                  title: '下午题',
                  subtitle: '案例分析 · 150分钟',
                  icon: Icons.nights_stay,
                  isSelected: _examType == 'afternoon',
                  onTap: () => setState(() => _examType = 'afternoon'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // 年份选择
          Text(
            '选择年份（可选）',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          _buildYearChips(),
          const SizedBox(height: 32),
          // 考试信息卡
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.marked),
                    const SizedBox(width: 8),
                    Text(
                      '考试须知',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _examType == 'morning'
                      ? '· 共75道单选题\n· 考试时间150分钟\n· 每题1分，满分75分\n· 45分及格'
                      : '· 案例分析大题\n· 考试时间150分钟\n· 注意审题和时间分配',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        height: 1.8,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          // 开始按钮
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _startExam,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                '开始考试',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildYearChips() {
    final yearsAsync = ref.watch(availableYearsProvider);
    return yearsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => const Text('加载失败'),
      data: (years) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('随机组卷'),
              selected: _selectedYear == null,
              onSelected: (_) => setState(() => _selectedYear = null),
              selectedColor: AppColors.primary.withValues(alpha: 0.2),
            ),
            ...years.map((year) {
              return ChoiceChip(
                label: Text('$year'),
                selected: _selectedYear == year,
                onSelected: (_) => setState(() => _selectedYear = year),
                selectedColor: AppColors.primary.withValues(alpha: 0.2),
              );
            }),
          ],
        );
      },
    );
  }

  Future<void> _startExam() async {
    final repo = ref.read(questionRepositoryProvider);
    final db = ref.read(databaseProvider);
    final examSessionDao = ExamSessionDao(db);

    final timeLimit = _examType == 'morning'
        ? AppConstants.morningTimeLimitMinutes * 60
        : AppConstants.afternoonTimeLimitMinutes * 60;

    final questionCount = _examType == 'morning'
        ? AppConstants.morningQuestionCount
        : 5;

    // 获取题目
    List<int> questionIds;
    if (_selectedYear != null) {
      final questions =
          await repo.getQuestionsByYear(_selectedYear!, _examType);
      questionIds = questions.map((q) => q.id).toList();
    } else {
      final questions =
          await repo.getRandomQuestions(_examType, questionCount);
      questionIds = questions.map((q) => q.id).toList();
    }

    if (questionIds.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('暂无可用题目')),
        );
      }
      return;
    }

    // 创建考试会话
    final sessionId = await examSessionDao.createSession(
      ExamSessionsCompanion.insert(
        examType: _examType,
        year: Value(_selectedYear),
        totalQuestions: questionIds.length,
        timeLimit: timeLimit,
      ),
    );

    if (mounted) {
      context.push(
        RoutePaths.exam,
        extra: {
          'sessionId': sessionId,
          'questionIds': questionIds,
          'timeLimit': timeLimit,
        },
      );
    }
  }
}

class _ExamTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ExamTypeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : null,
      child: Column(
        children: [
          Icon(
            icon,
            size: 36,
            color: isSelected ? AppColors.primary : Colors.grey,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.primary : null,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
