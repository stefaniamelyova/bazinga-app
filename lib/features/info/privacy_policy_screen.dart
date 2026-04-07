import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/gradient_pill_button.dart';
import 'widgets/info_card.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRIVACY POLICY',
                      style: AppTextStyles.screenTitle,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Your conversations are private. Bazinga is designed to analyze text without collecting or storing personal data.',
                      style: GoogleFonts.montserrat(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const InfoCard(
                      title: 'No monitoring',
                      body:
                          'Bazinga does not monitor your messages, chats, or conversations.\nThe app has no access to your messaging platforms or personal accounts.',
                    ),
                    const SizedBox(height: 12),
                    const InfoCard(
                      title: 'You stay in control',
                      body:
                          'Conversations are only analyzed when you choose to paste them into the app.\nNothing is accessed automatically - everything is user-controlled.',
                    ),
                    const SizedBox(height: 12),
                    const InfoCard(
                      title: 'No storage',
                      body:
                          'Your pasted messages are not stored, saved, or shared.\nThey are used only for temporary analysis and are not kept after processing.',
                    ),
                    const SizedBox(height: 12),
                    const InfoCard(
                      title: 'Your responsibility',
                      body:
                          'Avoid sharing sensitive or personal information when using the app.\nBazinga is designed for general communication analysis only.',
                      isGradient: true,
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        'Your privacy comes first.',
                        style: GoogleFonts.montserrat(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: GradientPillButton(
                label: 'GOT IT',
                onTap: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 16, 8),
      child: Row(
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                AppColors.brandHorizontal.createShader(bounds),
            blendMode: BlendMode.srcIn,
            child: Text('BAZINGA', style: AppTextStyles.brandName),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.close,
                size: 20,
                color: AppColors.textPrimary.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
