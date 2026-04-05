import 'package:flutter/material.dart';
import '../../../core/theme/app_text_styles.dart';
import '../models/onboarding_page_data.dart';
import 'onboarding_illustration.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingPageData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        children: [
          const Spacer(),
          IllustrationView(asset: data.illustrationAsset),
          const SizedBox(height: 40),
          Text(
            data.title,
            style: AppTextStyles.onboardingTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          Text(
            data.body,
            style: AppTextStyles.onboardingBody,
            textAlign: TextAlign.center,
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}
