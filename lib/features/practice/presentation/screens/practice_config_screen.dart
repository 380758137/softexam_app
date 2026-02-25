// 练习配置页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../question_bank/presentation/providers/question_providers.dart';

class PracticeConfigScreen extends ConsumerStatefulWidget {
  const PracticeConfigScreen({super.key});

  @override
  ConsumerState<PracticeConfigScreen> createState() =>
      _PracticeConfigScreenState();
}

class _PracticeConfigScreenState extends ConsumerState<PracticeConfigScreen> {
  String _session = 'morning';
  String _mode = 'sequential';
  int _questionCount = 20;
  int? _selectedYear;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('练习配置'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionTitle('考试场次'),
          const SizedBox(height: 8),
          _buildSessionSelector(),
          const SizedBox(height: 24),
          _buildSectionTitle('练习模式'),
          const SizedBox(height: 8),
          _buildModeSelector(),
          const SizedBox(height: 24),
          _buildSectionTitle('题目数量'),
          const SizedBox(height: 8),
          _buildCountSelector(),
          const SizedBox(height: 24),
          _buildSectionTitle('指定年份（可选）'),
          const SizedBox(height: 8),
          _buildYearSelector(),
          const SizedBox(height: 32),
          _buildStartButton(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildSessionSelector() {
    return Row(
      children: [
        Expanded(
          child: _SelectableCard(
            label: '上午题',
            subtitle: '75道单选',
            isSelected: _session == 'morning',
            onTap: () => setState(() => _session = 'morning'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SelectableCard(
            label: '下午题',
            subtitle: '案例分析',
            isSelected: _session == 'afternoon',
            onTap: () => setState(() => _session = 'afternoon'),
          ),
        ),
      ],
    );
  }

  Widget _buildModeSelector() {
    return Row(
      children: [
        Expanded(
          child: _SelectableCard(
            label: '顺序练习',
            subtitle: '按题号顺序',
            isSelected: _mode == 'sequential',
            onTap: () => setState(() => _mode = 'sequential'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SelectableCard(
            label: '随机练习',
            subtitle: '随机出题',
            isSelected: _mode == 'random',
            onTap: () => setState(() => _mode = 'random'),
          ),
        ),
      ],
    );
  }

  Widget _buildCountSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [10, 20, 30, 50, 75].map((count) {
        final isSelected = _questionCount == count;
        return ChoiceChip(
          label: Text('$count题'),
          selected: isSelected,
          onSelected: (_) => setState(() => _questionCount = count),
          selectedColor: AppColors.primary.withValues(alpha: 0.2),
        );
      }).toList(),
    );
  }

  Widget _buildYearSelector() {
    final yearsAsync = ref.watch(availableYearsProvider);
    return yearsAsync.when(
      loading: () => const SizedBox(
        height: 40,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (_, _) => const Text('加载失败'),
      data: (years) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('不限'),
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

  Widget _buildStartButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _startPractice,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
        ),
        child: const Text(
          '开始练习',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Future<void> _startPractice() async {
    final repo = ref.read(questionRepositoryProvider);
    List<int> questionIds;

    if (_mode == 'random') {
      final questions =
          await repo.getRandomQuestions(_session, _questionCount);
      questionIds = questions.map((q) => q.id).toList();
    } else {
      if (_selectedYear != null) {
        final questions =
            await repo.getQuestionsByYear(_selectedYear!, _session);
        questionIds = questions
            .take(_questionCount)
            .map((q) => q.id)
            .toList();
      } else {
        final questions =
            await repo.getRandomQuestions(_session, _questionCount);
        questionIds = questions.map((q) => q.id).toList();
      }
    }

    if (questionIds.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('暂无可用题目')),
        );
      }
      return;
    }

    if (mounted) {
      context.push(
        RoutePaths.practice,
        extra: {'questionIds': questionIds, 'mode': _mode},
      );
    }
  }
}

class _SelectableCard extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _SelectableCard({
    required this.label,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      color: isSelected
          ? AppColors.primary.withValues(alpha: 0.1)
          : null,
      child: Column(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.primary : null,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.7)
                      : Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.5),
                ),
          ),
        ],
      ),
    );
  }
}
