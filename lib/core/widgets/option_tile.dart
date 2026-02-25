// 选项卡片组件（A/B/C/D 选项）
// @author liusheng
// @date 2026-02-25
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

enum OptionState { normal, selected, correct, wrong }

class OptionTile extends StatelessWidget {
  final String label;
  final String content;
  final OptionState state;
  final VoidCallback? onTap;

  const OptionTile({
    super.key,
    required this.label,
    required this.content,
    this.state = OptionState.normal,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: _backgroundColor(isDark),
        borderRadius: BorderRadius.circular(AppTheme.radiusButton),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusButton),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              border: Border.all(color: _borderColor(isDark), width: 1.5),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabelCircle(context),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    content,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: _textColor(isDark),
                        ),
                  ),
                ),
                if (state == OptionState.correct)
                  const Icon(Icons.check_circle, color: AppColors.correct, size: 20),
                if (state == OptionState.wrong)
                  const Icon(Icons.cancel, color: AppColors.wrong, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabelCircle(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _labelBgColor(),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: _labelTextColor(),
          ),
        ),
      ),
    );
  }

  Color _backgroundColor(bool isDark) {
    switch (state) {
      case OptionState.correct:
        return AppColors.correctLight;
      case OptionState.wrong:
        return AppColors.wrongLight;
      case OptionState.selected:
        return isDark ? AppColors.primary.withValues(alpha: 0.2) : AppColors.markedLight;
      case OptionState.normal:
        return isDark ? AppColors.darkCard : AppColors.lightSurface;
    }
  }

  Color _borderColor(bool isDark) {
    switch (state) {
      case OptionState.correct:
        return AppColors.correct;
      case OptionState.wrong:
        return AppColors.wrong;
      case OptionState.selected:
        return AppColors.primary;
      case OptionState.normal:
        return isDark ? AppColors.darkDivider : AppColors.lightDivider;
    }
  }

  Color _textColor(bool isDark) {
    switch (state) {
      case OptionState.correct:
        return AppColors.correct;
      case OptionState.wrong:
        return AppColors.wrong;
      default:
        return isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    }
  }

  Color _labelBgColor() {
    switch (state) {
      case OptionState.correct:
        return AppColors.correct;
      case OptionState.wrong:
        return AppColors.wrong;
      case OptionState.selected:
        return AppColors.primary;
      case OptionState.normal:
        return Colors.grey.shade300;
    }
  }

  Color _labelTextColor() {
    switch (state) {
      case OptionState.normal:
        return Colors.grey.shade700;
      default:
        return Colors.white;
    }
  }
}
