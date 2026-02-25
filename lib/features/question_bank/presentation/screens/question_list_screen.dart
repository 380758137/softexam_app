// 题目列表页面 - 显示某年份某场次的题目
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/difficulty_indicator.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/question_providers.dart';

class QuestionListScreen extends ConsumerWidget {
  final int year;
  final String session;

  const QuestionListScreen({
    super.key,
    required this.year,
    required this.session,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questionsAsync = ref.watch(
      questionsByYearProvider((year: year, session: session)),
    );
    final sessionName = session == 'morning' ? '上午题' : '下午题';

    return Scaffold(
      appBar: AppBar(
        title: Text('$year年 $sessionName'),
        actions: [
          IconButton(
            icon: const Icon(Icons.play_arrow),
            tooltip: '开始练习',
            onPressed: () {
              final questions = questionsAsync.valueOrNull;
              if (questions != null && questions.isNotEmpty) {
                context.push(
                  RoutePaths.practice,
                  extra: {
                    'questionIds': questions.map((q) => q.id).toList(),
                    'mode': 'sequential',
                  },
                );
              }
            },
          ),
        ],
      ),
      body: questionsAsync.when(
        loading: () => const LoadingWidget(message: '加载题目...'),
        error: (err, _) => EmptyStateWidget(
          icon: Icons.error_outline,
          title: '加载失败',
          subtitle: err.toString(),
        ),
        data: (questions) {
          if (questions.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.quiz_outlined,
              title: '暂无题目',
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: questions.length,
            itemBuilder: (context, index) {
              final q = questions[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    child: Text('${q.questionNumber}'),
                  ),
                  title: Text(
                    q.content.length > 50
                        ? '${q.content.substring(0, 50)}...'
                        : q.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Row(
                    children: [
                      DifficultyIndicator(difficulty: q.difficulty, size: 8),
                      const SizedBox(width: 8),
                      if (q.tags.isNotEmpty)
                        Flexible(
                          child: Text(
                            q.tags.first,
                            style: Theme.of(context).textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    context.push(
                      RoutePaths.practice,
                      extra: {
                        'questionIds': [q.id],
                        'mode': 'sequential',
                      },
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
