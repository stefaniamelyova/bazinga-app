import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/bazinga_logo_mark.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.brand),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BazingaLogoMark(size: 80),
              const SizedBox(height: 24),
              Text('BAZINGA!', style: AppTextStyles.splashTitle),
            ],
          ),
        ),
      ),
    );
  }
}
