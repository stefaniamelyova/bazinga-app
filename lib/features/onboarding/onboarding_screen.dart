import 'package:flutter/material.dart';
import '../../core/navigation/app_transitions.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/gradient_pill_button.dart';
import '../home/home_screen.dart';
import 'models/onboarding_page_data.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController.addListener(_onScroll);
  }

  void _onScroll() {
    final page = _pageController.page?.round() ?? 0;
    if (page != _currentPage) setState(() => _currentPage = page);
  }

  void _onButtonTap() {
    if (_currentPage < kOnboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.of(context).pushReplacement(
        AppTransitions.slideUp(const HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    _pageController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: kOnboardingPages.length,
                itemBuilder: (_, i) => OnboardingPage(data: kOnboardingPages[i]),
              ),
            ),
            PageIndicator(
              count: kOnboardingPages.length,
              current: _currentPage,
            ),
            const SizedBox(height: 28),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GradientPillButton(
                label: kOnboardingPages[_currentPage].buttonLabel,
                onTap: _onButtonTap,
              ),
            ),
            SizedBox(
              height: (MediaQuery.of(context).padding.bottom + 16)
                  .clamp(16.0, double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}
