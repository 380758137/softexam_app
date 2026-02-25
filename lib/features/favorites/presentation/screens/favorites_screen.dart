// 收藏夹页面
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
import '../providers/favorite_providers.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  String? _selectedGroup;

  @override
  Widget build(BuildContext context) {
    final groupsAsync = ref.watch(favoriteGroupsProvider);
    final favoritesAsync = ref.watch(favoritesProvider(_selectedGroup));

    return Scaffold(
      appBar: AppBar(
        title: const Text('收藏夹'),
      ),
      body: Column(
        children: [
          // 分组选择
          groupsAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (_, _) => const SizedBox.shrink(),
            data: (groups) {
              if (groups.isEmpty) return const SizedBox.shrink();
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    FilterChip(
                      label: const Text('全部'),
                      selected: _selectedGroup == null,
                      onSelected: (_) =>
                          setState(() => _selectedGroup = null),
                      selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    ),
                    const SizedBox(width: 8),
                    ...groups.map((group) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(group),
                          selected: _selectedGroup == group,
                          onSelected: (_) =>
                              setState(() => _selectedGroup = group),
                          selectedColor:
                              AppColors.primary.withValues(alpha: 0.2),
                        ),
                      );
                    }),
                  ],
                ),
              );
            },
          ),
          // 收藏列表
          Expanded(
            child: favoritesAsync.when(
              loading: () => const LoadingWidget(message: '加载收藏...'),
              error: (err, _) => EmptyStateWidget(
                icon: Icons.error_outline,
                title: '加载失败',
                subtitle: err.toString(),
              ),
              data: (favorites) {
                if (favorites.isEmpty) {
                  return const EmptyStateWidget(
                    icon: Icons.bookmark_border,
                    title: '暂无收藏',
                    subtitle: '在做题时点击收藏按钮即可收藏题目',
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final fav = favorites[index];
                    return FutureBuilder<QuestionModel?>(
                      future: ref
                          .read(questionRepositoryProvider)
                          .getQuestionById(fav.questionId),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Card(
                            child: ListTile(
                              leading:
                                  CircularProgressIndicator(strokeWidth: 2),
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
                                const Icon(Icons.bookmark,
                                    color: AppColors.favorite),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        q.content.length > 60
                                            ? '${q.content.substring(0, 60)}...'
                                            : q.content,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${q.year}年 · ${fav.groupName}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.grey),
                                  onPressed: () async {
                                    await ref
                                        .read(favoriteDaoProvider)
                                        .removeFavorite(fav.questionId);
                                    ref.invalidate(
                                        favoritesProvider(_selectedGroup));
                                    ref.invalidate(favoriteGroupsProvider);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
