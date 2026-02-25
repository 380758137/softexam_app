// 模拟考试答题页面
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../core/widgets/option_tile.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/exam_provider.dart';

class ExamScreen extends ConsumerStatefulWidget {
  final int sessionId;
  final List<int> questionIds;
  final int timeLimit;

  const ExamScreen({
    super.key,
    required this.sessionId,
    required this.questionIds,
    required this.timeLimit,
  });

  @override
  ConsumerState<ExamScreen> createState() => _ExamScreenState();
}

class _ExamScreenState extends ConsumerState<ExamScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(examProvider.notifier).init(
            widget.sessionId,
            widget.questionIds,
            widget.timeLimit,
          );
    });
  }

  String _formatTime(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final examState = ref.watch(examProvider);

    return examState.when(
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('模拟考试')),
        body: const LoadingWidget(message: '加载考试...'),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('模拟考试')),
        body: Center(child: Text('加载失败: $err')),
      ),
      data: (state) {
        if (state.isSubmitted) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.pushReplacement(
              RoutePaths.examResult,
              extra: state.sessionId,
            );
          });
          return const Scaffold(body: LoadingWidget(message: '批改中...'));
        }

        final question = state.questions[state.currentIndex];
        final userAnswer = state.userAnswers[question.id];
        final isWarning = state.remainingSeconds < 600; // 小于10分钟

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _showExitDialog(context);
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                _formatTime(state.remainingSeconds),
                style: TextStyle(
                  color: isWarning ? AppColors.wrong : null,
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _showExitDialog(context),
              ),
              actions: [
                // 标记按钮
                IconButton(
                  icon: Icon(
                    state.markedQuestions[question.id] == true
                        ? Icons.flag
                        : Icons.flag_outlined,
                    color: state.markedQuestions[question.id] == true
                        ? AppColors.favorite
                        : null,
                  ),
                  onPressed: () {
                    ref.read(examProvider.notifier).toggleMark(question.id);
                  },
                ),
                // 答题卡
                TextButton(
                  onPressed: () => _showAnswerSheet(context, state),
                  child: Text(
                    '${state.userAnswers.length}/${state.questions.length}',
                  ),
                ),
              ],
            ),
            body: Column(
              children: [
                // 进度条
                LinearProgressIndicator(
                  value: (state.currentIndex + 1) / state.questions.length,
                  backgroundColor: Colors.grey.shade200,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '第${state.currentIndex + 1}题',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        MarkdownBody(
                          data: question.content,
                          styleSheet: MarkdownStyleSheet(
                            p: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.8,
                                ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // 选项
                        question.map(
                          choice: (q) {
                            return Column(
                              children: q.options.entries.map((entry) {
                                OptionState optionState = OptionState.normal;
                                if (entry.key == userAnswer) {
                                  optionState = OptionState.selected;
                                }
                                return OptionTile(
                                  label: entry.key,
                                  content: entry.value,
                                  state: optionState,
                                  onTap: () {
                                    ref.read(examProvider.notifier).selectAnswer(
                                          question.id,
                                          entry.key,
                                        );
                                  },
                                );
                              }).toList(),
                            );
                          },
                          caseAnalysis: (q) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: q.subQuestions.map((sub) {
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '问题 ${sub.subNumber}（${sub.score}分）',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall,
                                        ),
                                        const SizedBox(height: 8),
                                        MarkdownBody(data: sub.content),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                // 底部操作栏
                _buildBottomBar(state),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomBar(dynamic state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (state.currentIndex > 0)
            Expanded(
              child: OutlinedButton(
                onPressed: () =>
                    ref.read(examProvider.notifier).previousQuestion(),
                child: const Text('上一题'),
              ),
            ),
          if (state.currentIndex > 0) const SizedBox(width: 12),
          Expanded(
            child: state.currentIndex < state.questions.length - 1
                ? ElevatedButton(
                    onPressed: () =>
                        ref.read(examProvider.notifier).nextQuestion(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('下一题'),
                  )
                : ElevatedButton(
                    onPressed: () => _showSubmitDialog(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.correct,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('交卷'),
                  ),
          ),
        ],
      ),
    );
  }

  void _showSubmitDialog(BuildContext context) {
    final unanswered = ref.read(examProvider.notifier).getUnansweredCount();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('确认交卷'),
          content: Text(
            unanswered > 0
                ? '还有 $unanswered 道题未作答，确定要交卷吗？'
                : '确定要交卷吗？',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('继续答题'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ref.read(examProvider.notifier).submitExam();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.correct,
              ),
              child: const Text('确认交卷'),
            ),
          ],
        );
      },
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('退出考试'),
          content: const Text('退出将放弃本次考试，确定要退出吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('继续考试'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                context.pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.wrong,
              ),
              child: const Text('退出'),
            ),
          ],
        );
      },
    );
  }

  void _showAnswerSheet(BuildContext context, dynamic state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.5,
          maxChildSize: 0.8,
          minChildSize: 0.3,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    '答题卡',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '已答 ${state.userAnswers.length}/${state.questions.length}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 8,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: state.questions.length,
                      itemBuilder: (context, index) {
                        final q = state.questions[index];
                        final isAnswered = state.userAnswers.containsKey(q.id);
                        final isMarked =
                            state.markedQuestions[q.id] == true;
                        final isCurrent = index == state.currentIndex;

                        Color bgColor;
                        if (isCurrent) {
                          bgColor = AppColors.primary;
                        } else if (isAnswered) {
                          bgColor = AppColors.correct.withValues(alpha: 0.7);
                        } else {
                          bgColor = Colors.grey.shade300;
                        }

                        return GestureDetector(
                          onTap: () {
                            ref
                                .read(examProvider.notifier)
                                .goToQuestion(index);
                            Navigator.pop(context);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(6),
                              border: isMarked
                                  ? Border.all(
                                      color: AppColors.favorite, width: 2)
                                  : null,
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: isCurrent || isAnswered
                                      ? Colors.white
                                      : Colors.black54,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _showSubmitDialog(this.context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.correct,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('交卷'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
