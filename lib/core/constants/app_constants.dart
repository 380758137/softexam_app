// 应用全局常量
// @author liusheng
// @date 2026-02-25

class AppConstants {
  AppConstants._();

  static const String appName = '软考刷题';
  static const String appVersion = '1.0.0';

  // 考试科目
  static const String subjectSoftwareDesigner = 'software_designer';

  // 考试场次
  static const String sessionMorning = 'morning';
  static const String sessionAfternoon = 'afternoon';

  // 题目类型
  static const String typeChoice = 'choice';
  static const String typeCase = 'case';

  // 答题来源
  static const String sourcePractice = 'practice';
  static const String sourceExam = 'exam';

  // 上午题配置
  static const int morningQuestionCount = 75;
  static const int morningTimeLimitMinutes = 150;

  // 下午题配置
  static const int afternoonTimeLimitMinutes = 150;

  // 题库年份范围
  static const int questionYearStart = 2004;
  static const int questionYearEnd = 2025;

  // 数据库
  static const String dbFileName = 'softexam.db';
  static const String initialDbAsset = 'assets/db/softexam_initial.db';

  // 网络
  static const String baseUrl = 'https://api.softexam.com';
  static const Duration networkTimeout = Duration(seconds: 30);

  // 分页
  static const int defaultPageSize = 20;
}
