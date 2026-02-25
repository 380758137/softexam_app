// 错题本页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../question_bank/presentation/providers/question_providers.dart';
import '../../../question_bank/domain/models/question_model.dart';

class WrongBookScreen extends ConsumerWidget {
  const WrongBookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wrongIdsAsync = ref.watch(wrongQuestionIdsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('错题本'),
        actions: [
          wrongIdsAsync.maybeWhen(
            data: (ids) => ids.isNotEmpty
                ? TextButton.icon(
                    onPressed: () {
                      context.push(
                        RoutePaths.practice,
                        extra: {
                          'questionIds': ids,
                          'mode': 'sequential',
                        },
                      );
                    },
                    icon: const Icon(Icons.play_arrow, size: 18),
                    label: const Text('练习错题'),
                  )
                : const SizedBox.shrink(),
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: wrongIdsAsync.when(
        loading: () => const LoadingWidget(message: '加载错题...'),
        error: (err, _) => EmptyStateWidget(
          icon: Icons.error_outline,
          title: '加载失败',
          subtitle: err.toString(),
        ),
        data: (wrongIds) {
          if (wrongIds.isEmpty) {
            return const EmptyStateWidget(
              icon: Icons.check_circle_outline,
              title: '暂无错题',
              subtitle: '做完练习后，做错的题目会自动收录到这里',
            );
          }
          return _WrongQuestionList(questionIds: wrongIds);
        },
      ),
    );
  }
}

class _WrongQuestionList extends ConsumerWidget {
  final List<int> questionIds;

  const _WrongQuestionList({required this.questionIds});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: questionIds.length,
      itemBuilder: (context, index) {
        return FutureBuilder<QuestionModel?>(
          future: ref
              .read(questionRepositoryProvider)
              .getQuestionById(questionIds[index]),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Card(
                child: ListTile(
                  leading: CircularProgressIndicator(strokeWidth: 2),
                  title: Text('加载中...'),
                ),
              );
            }
            final q = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AppCard(
                onTap: () {
                  context.push(
                    RoutePaths.practice,
                    extra: {
                      'questionIds': [q.id],
                      'mode': 'sequential',
                    },
                  );
                },
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.wrongLight,
                      foregroundColor: AppColors.wrong,
                      child: Text('${q.questionNumber}'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q.content.length > 60
                                ? '${q.content.substring(0, 60)}...'
                                : q.content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${q.year}年 · ${q.session == 'morning' ? '上午题' : '下午题'}',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
