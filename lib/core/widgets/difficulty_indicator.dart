// 难度指示器组件
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DifficultyIndicator extends StatelessWidget {
  final int difficulty;
  final double size;

  const DifficultyIndicator({
    super.key,
    required this.difficulty,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 2),
          child: Icon(
            Icons.circle,
            size: size,
            color: index < difficulty ? _getColor() : Colors.grey.shade300,
          ),
        );
      }),
    );
  }

  Color _getColor() {
    switch (difficulty) {
      case 1:
        return AppColors.difficulty1;
      case 2:
        return AppColors.difficulty2;
      case 3:
        return AppColors.difficulty3;
      case 4:
        return AppColors.difficulty4;
      case 5:
        return AppColors.difficulty5;
      default:
        return AppColors.difficulty3;
    }
  }
}
