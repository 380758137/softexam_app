// GoRouter 路由配置
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/question_bank/presentation/screens/question_bank_screen.dart';
import '../../features/question_bank/presentation/screens/question_list_screen.dart';
import '../../features/wrong_book/presentation/screens/wrong_book_screen.dart';
import '../../features/statistics/presentation/screens/statistics_screen.dart';
import '../../features/settings/presentation/screens/profile_screen.dart';
import '../../features/practice/presentation/screens/practice_config_screen.dart';
import '../../features/practice/presentation/screens/practice_screen.dart';
import '../../features/practice/presentation/screens/practice_result_screen.dart';
import '../../features/exam/presentation/screens/exam_config_screen.dart';
import '../../features/exam/presentation/screens/exam_screen.dart';
import '../../features/exam/presentation/screens/exam_result_screen.dart';
import '../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import 'scaffold_with_nav_bar.dart';

/// 路由路径常量
class RoutePaths {
  RoutePaths._();

  static const String home = '/home';
  static const String questionBank = '/question-bank';
  static const String questionList = '/question-bank/list';
  static const String wrongBook = '/wrong-book';
  static const String statistics = '/statistics';
  static const String profile = '/profile';

  // 全屏路由
  static const String practiceConfig = '/practice/config';
  static const String practice = '/practice';
  static const String practiceResult = '/practice/result';
  static const String examConfig = '/exam/config';
  static const String exam = '/exam';
  static const String examResult = '/exam/result';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// 应用路由配置
final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: RoutePaths.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _shellNavigatorKey,
          routes: [
            GoRoute(
              path: RoutePaths.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.questionBank,
              builder: (context, state) => const QuestionBankScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.wrongBook,
              builder: (context, state) => const WrongBookScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.statistics,
              builder: (context, state) => const StatisticsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.profile,
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    // 全屏路由
    GoRoute(
      path: RoutePaths.questionList,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return QuestionListScreen(
          year: extra?['year'] as int? ?? 2024,
          session: extra?['session'] as String? ?? 'morning',
        );
      },
    ),
    GoRoute(
      path: RoutePaths.practiceConfig,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const PracticeConfigScreen(),
    ),
    GoRoute(
      path: RoutePaths.practice,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return PracticeScreen(
          questionIds: extra['questionIds'] as List<int>,
          mode: extra['mode'] as String? ?? 'sequential',
        );
      },
    ),
    GoRoute(
      path: RoutePaths.practiceResult,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return PracticeResultScreen(
          correctCount: extra['correctCount'] as int,
          totalCount: extra['totalCount'] as int,
          timeSpent: extra['timeSpent'] as int,
        );
      },
    ),
    GoRoute(
      path: RoutePaths.examConfig,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const ExamConfigScreen(),
    ),
    GoRoute(
      path: RoutePaths.exam,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return ExamScreen(
          sessionId: extra['sessionId'] as int,
          questionIds: extra['questionIds'] as List<int>,
          timeLimit: extra['timeLimit'] as int,
        );
      },
    ),
    GoRoute(
      path: RoutePaths.examResult,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final sessionId = state.extra as int;
        return ExamResultScreen(sessionId: sessionId);
      },
    ),
    GoRoute(
      path: RoutePaths.favorites,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const FavoritesScreen(),
    ),
    GoRoute(
      path: RoutePaths.settings,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
