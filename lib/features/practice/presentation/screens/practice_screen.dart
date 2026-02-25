// 练习答题页面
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
import '../../../question_bank/domain/models/question_model.dart';
import '../providers/practice_provider.dart';

class PracticeScreen extends ConsumerStatefulWidget {
  final List<int> questionIds;
  final String mode;

  const PracticeScreen({
    super.key,
    required this.questionIds,
    required this.mode,
  });

  @override
  ConsumerState<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends ConsumerState<PracticeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(practiceProvider.notifier).init(widget.questionIds, widget.mode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final practiceState = ref.watch(practiceProvider);

    return practiceState.when(
      loading: () => Scaffold(
        appBar: AppBar(title: const Text('练习')),
        body: const LoadingWidget(message: '加载题目中...'),
      ),
      error: (err, _) => Scaffold(
        appBar: AppBar(title: const Text('练习')),
        body: Center(child: Text('加载失败: $err')),
      ),
      data: (state) {
        if (state.isCompleted) {
          final results = ref.read(practiceProvider.notifier).getResults();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            context.pushReplacement(
              RoutePaths.practiceResult,
              extra: {
                'correctCount': results.correct,
                'totalCount': results.total,
                'timeSpent': results.timeSpent,
              },
            );
          });
          return const Scaffold(body: LoadingWidget());
        }

        final question = state.questions[state.currentIndex];
        final hasAnswered = state.userAnswers.containsKey(question.id);

        return Scaffold(
          appBar: AppBar(
            title: Text('${state.currentIndex + 1}/${state.questions.length}'),
            actions: [
              TextButton(
                onPressed: () {
                  _showQuestionGrid(context, state);
                },
                child: const Text('答题卡'),
              ),
            ],
          ),
          body: Column(
            children: [
              // 进度条
              LinearProgressIndicator(
                value: (state.currentIndex + 1) / state.questions.length,
                backgroundColor: Colors.grey.shade200,
                valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              ),
              // 题目内容
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 题号和标签
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '第${question.questionNumber}题',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${question.year}年',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // 题目内容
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
                      _buildOptions(question, state),
                      // 解析
                      if (state.showExplanation && question.explanation != null)
                        _buildExplanation(question),
                    ],
                  ),
                ),
              ),
              // 底部导航
              _buildBottomBar(state, hasAnswered),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOptions(QuestionModel question, dynamic state) {
    return question.map(
      choice: (q) {
        final entries = q.options.entries.toList();
        final userAnswer = state.userAnswers[q.id] as String?;
        return Column(
          children: entries.map((entry) {
            OptionState optionState = OptionState.normal;
            if (userAnswer != null) {
              if (entry.key == q.answer) {
                optionState = OptionState.correct;
              } else if (entry.key == userAnswer) {
                optionState = OptionState.wrong;
              }
            }
            return OptionTile(
              label: entry.key,
              content: entry.value,
              state: optionState,
              onTap: userAnswer == null
                  ? () {
                      ref.read(practiceProvider.notifier).selectAnswer(entry.key);
                    }
                  : null,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '问题 ${sub.subNumber}（${sub.score}分）',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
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
    );
  }

  Widget _buildExplanation(QuestionModel question) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.markedLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.marked.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline, color: AppColors.marked, size: 20),
              const SizedBox(width: 8),
              Text(
                '解析',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: AppColors.marked,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          MarkdownBody(
            data: question.explanation ?? '',
            styleSheet: MarkdownStyleSheet(
              p: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(dynamic state, bool hasAnswered) {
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
                onPressed: () {
                  ref.read(practiceProvider.notifier).previousQuestion();
                },
                child: const Text('上一题'),
              ),
            ),
          if (state.currentIndex > 0) const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: hasAnswered
                  ? () {
                      ref.read(practiceProvider.notifier).nextQuestion();
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: Text(
                state.currentIndex < state.questions.length - 1
                    ? '下一题'
                    : '完成',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showQuestionGrid(BuildContext context, dynamic state) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '答题卡',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(state.questions.length, (index) {
                  final q = state.questions[index];
                  final isAnswered = state.userAnswers.containsKey(q.id);
                  final isCorrect = state.answerResults[q.id];
                  final isCurrent = index == state.currentIndex;

                  Color bgColor;
                  if (isCorrect == true) {
                    bgColor = AppColors.correct;
                  } else if (isCorrect == false) {
                    bgColor = AppColors.wrong;
                  } else if (isCurrent) {
                    bgColor = AppColors.primary;
                  } else {
                    bgColor = Colors.grey.shade300;
                  }

                  return GestureDetector(
                    onTap: () {
                      ref.read(practiceProvider.notifier).goToQuestion(index);
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: isAnswered || isCurrent
                                ? Colors.white
                                : Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
