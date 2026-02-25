// 应用文本样式定义
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextTheme get textTheme {
    return GoogleFonts.notoSansScTextTheme();
  }

  // 标题
  static TextStyle headline1(BuildContext context) =>
      Theme.of(context).textTheme.headlineLarge!;

  static TextStyle headline2(BuildContext context) =>
      Theme.of(context).textTheme.headlineMedium!;

  static TextStyle headline3(BuildContext context) =>
      Theme.of(context).textTheme.headlineSmall!;

  // 正文
  static TextStyle body1(BuildContext context) =>
      Theme.of(context).textTheme.bodyLarge!;

  static TextStyle body2(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium!;

  // 标签
  static TextStyle label(BuildContext context) =>
      Theme.of(context).textTheme.labelLarge!;

  static TextStyle caption(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!;
}
