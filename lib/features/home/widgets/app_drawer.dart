import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../info/how_it_works_screen.dart';
import '../../info/privacy_policy_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: ShaderMask(
                shaderCallback: (bounds) =>
                    AppColors.brandHorizontal.createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: Text('BAZINGA', style: AppTextStyles.brandName),
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.help_outline_rounded,
                  color: AppColors.textPrimary),
              title: Text(
                'How it works',
                style: AppTextStyles.onboardingBody.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HowItWorksScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.shield_outlined,
                  color: AppColors.textPrimary),
              title: Text(
                'Privacy Policy',
                style: AppTextStyles.onboardingBody.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PrivacyPolicyScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
