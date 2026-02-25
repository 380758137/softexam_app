// 题库浏览页面 - 按年份/知识点浏览
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/question_providers.dart';

class QuestionBankScreen extends ConsumerStatefulWidget {
  const QuestionBankScreen({super.key});

  @override
  ConsumerState<QuestionBankScreen> createState() => _QuestionBankScreenState();
}

class _QuestionBankScreenState extends ConsumerState<QuestionBankScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('题库'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '按年份'),
            Tab(text: '按知识点'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _YearListView(),
          _TagListView(),
        ],
      ),
    );
  }
}

class _YearListView extends ConsumerWidget {
  const _YearListView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final yearsAsync = ref.watch(availableYearsProvider);
    return yearsAsync.when(
      loading: () => const LoadingWidget(message: '加载年份...'),
      error: (err, _) => EmptyStateWidget(
        icon: Icons.error_outline,
        title: '加载失败',
        subtitle: err.toString(),
      ),
      data: (years) {
        if (years.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.library_books_outlined,
            title: '暂无题目',
            subtitle: '题库数据将在后续更新中添加',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: years.length,
          itemBuilder: (context, index) {
            final year = years[index];
            return _YearCard(year: year);
          },
        );
      },
    );
  }
}

class _YearCard extends ConsumerWidget {
  final int year;

  const _YearCard({required this.year});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final morningCount = ref.watch(
      questionCountProvider((session: 'morning', year: year)),
    );
    final afternoonCount = ref.watch(
      questionCountProvider((session: 'afternoon', year: year)),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$year年',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const Spacer(),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _SessionChip(
                  label: '上午题',
                  count: morningCount.valueOrNull ?? 0,
                  onTap: () {
                    context.push(
                      RoutePaths.questionList,
                      extra: {'year': year, 'session': 'morning'},
                    );
                  },
                ),
                const SizedBox(width: 12),
                _SessionChip(
                  label: '下午题',
                  count: afternoonCount.valueOrNull ?? 0,
                  onTap: () {
                    context.push(
                      RoutePaths.questionList,
                      extra: {'year': year, 'session': 'afternoon'},
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionChip extends StatelessWidget {
  final String label;
  final int count;
  final VoidCallback? onTap;

  const _SessionChip({
    required this.label,
    required this.count,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(width: 4),
              Text(
                '($count题)',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.6),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TagListView extends ConsumerWidget {
  const _TagListView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(allTagsProvider);
    return tagsAsync.when(
      loading: () => const LoadingWidget(message: '加载知识点...'),
      error: (err, _) => EmptyStateWidget(
        icon: Icons.error_outline,
        title: '加载失败',
        subtitle: err.toString(),
      ),
      data: (tags) {
        if (tags.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.label_outline,
            title: '暂无知识点标签',
            subtitle: '题目数据加载后将显示知识点分类',
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tags.length,
          itemBuilder: (context, index) {
            return AppCard(
              onTap: () {
                // TODO: 导航到标签题目列表
              },
              child: Row(
                children: [
                  const Icon(
                    Icons.label_outline,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tags[index],
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
