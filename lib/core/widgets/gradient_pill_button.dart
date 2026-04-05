import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class GradientPillButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const GradientPillButton({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        height: 52,
        decoration: BoxDecoration(
          gradient: AppColors.brandHorizontal,
          borderRadius: BorderRadius.circular(26),
        ),
        alignment: Alignment.center,
        child: Text(label, style: AppTextStyles.buttonLabel),
      ),
    );
  }
}
