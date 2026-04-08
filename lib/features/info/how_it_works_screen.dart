import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/gradient_pill_button.dart';
import 'widgets/info_card.dart';

class HowItWorksScreen extends StatefulWidget {
  const HowItWorksScreen({super.key});

  @override
  State<HowItWorksScreen> createState() => _HowItWorksScreenState();
}

class _HowItWorksScreenState extends State<HowItWorksScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  late final Animation<double> _anim1;
  late final Animation<double> _anim2;
  late final Animation<double> _anim3;
  late final Animation<double> _anim4;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _anim1 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    _anim2 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 0.75, curve: Curves.easeOut),
    );
    _anim3 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.30, 0.90, curve: Curves.easeOut),
    );
    _anim4 = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.45, 1.0, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _animated(Widget child, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.08),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }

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
                    _animated(
                      Text(
                        'HOW IT WORKS?',
                        style: AppTextStyles.screenTitle,
                      ),
                      _anim1,
                    ),
                    const SizedBox(height: 20),
                    _animated(
                      const InfoCard(
                        title: 'Paste a conversation',
                        body:
                            'Copy any message or chat into the app.\nNo accounts or connections required - your data stays private.',
                      ),
                      _anim1,
                    ),
                    const SizedBox(height: 12),
                    _animated(
                      const InfoCard(
                        title: 'We analyze the message',
                        body:
                            'Bazinga looks at wording, emotional tone,\nand context to find possible sarcasm patterns..',
                      ),
                      _anim2,
                    ),
                    const SizedBox(height: 12),
                    _animated(
                      const InfoCard(
                        title: 'Get your result',
                        body:
                            'You\'ll see a probability score and a short explanation\nshowing why the message might be sarcastic.',
                      ),
                      _anim3,
                    ),
                    const SizedBox(height: 12),
                    _animated(
                      const InfoCard(
                        title: 'Not always exact',
                        body:
                            'Sarcasm depends on context, tone, and people.\nBazinga gives suggestions - not final answers.',
                        isGradient: true,
                      ),
                      _anim4,
                    ),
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
