import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../models/onboarding_page_data.dart';

class IllustrationView extends StatelessWidget {
  final OnboardingIllustration type;

  const IllustrationView({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return switch (type) {
      OnboardingIllustration.paste => const _PasteIllustration(),
      OnboardingIllustration.analyze => const _AnalyzeIllustration(),
      OnboardingIllustration.reveal => const _RevealIllustration(),
    };
  }
}

// ─── Shared painters ─────────────────────────────────────────────────────────

class _GradientBubblePainter extends CustomPainter {
  final bool tailOnLeft;
  const _GradientBubblePainter({this.tailOnLeft = true});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final paint = Paint()..shader = AppColors.brand.createShader(rect);

    const radius = Radius.circular(20);
    final tailH = size.height * 0.13;
    final bubbleH = size.height - tailH;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, bubbleH),
        radius,
      ));

    final tx = tailOnLeft ? size.width * 0.22 : size.width * 0.72;
    path
      ..moveTo(tx - 10, bubbleH)
      ..lineTo(tailOnLeft ? tx - 16 : tx + 6, size.height)
      ..lineTo(tx + 10, bubbleH)
      ..close();

    canvas.drawPath(path, paint);

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final lx = size.width * 0.18;
    final rx = size.width * 0.82;
    canvas.drawLine(Offset(lx, bubbleH * 0.32), Offset(rx, bubbleH * 0.32), linePaint);
    canvas.drawLine(Offset(lx, bubbleH * 0.52), Offset(rx * 0.86, bubbleH * 0.52), linePaint);
    canvas.drawLine(Offset(lx, bubbleH * 0.68), Offset(rx * 0.68, bubbleH * 0.68), linePaint);
  }

  @override
  bool shouldRepaint(_GradientBubblePainter old) => old.tailOnLeft != tailOnLeft;
}

class _OutlineBubblePainter extends CustomPainter {
  const _OutlineBubblePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    const radius = Radius.circular(16);
    final tailH = size.height * 0.13;
    final bubbleH = size.height - tailH;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, bubbleH),
        radius,
      ),
      strokePaint,
    );

    final tailPath = Path()
      ..moveTo(size.width * 0.72, bubbleH)
      ..lineTo(size.width * 0.84, size.height)
      ..lineTo(size.width * 0.84, bubbleH)
      ..close();
    canvas.drawPath(tailPath, strokePaint);

    final linePaint = Paint()
      ..color = AppColors.textPrimary.withValues(alpha: 0.18)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final lx = size.width * 0.18;
    final rx = size.width * 0.82;
    canvas.drawLine(Offset(lx, bubbleH * 0.32), Offset(rx, bubbleH * 0.32), linePaint);
    canvas.drawLine(Offset(lx, bubbleH * 0.52), Offset(rx * 0.84, bubbleH * 0.52), linePaint);
    canvas.drawLine(Offset(lx, bubbleH * 0.68), Offset(rx * 0.66, bubbleH * 0.68), linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ─── Illustration 1: Paste ────────────────────────────────────────────────────

class _PasteIllustration extends StatelessWidget {
  const _PasteIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(200, 160),
            painter: const _GradientBubblePainter(),
          ),
          Positioned(
            top: 38,
            left: 60,
            child: Icon(Icons.favorite, size: 18, color: AppColors.coral.withValues(alpha: 0.85)),
          ),
          Positioned(
            top: 22,
            right: 72,
            child: Icon(Icons.remove_red_eye_outlined, size: 18, color: AppColors.purple.withValues(alpha: 0.8)),
          ),
          Positioned(
            top: 68,
            left: 44,
            child: Icon(Icons.settings, size: 20, color: AppColors.orange.withValues(alpha: 0.7)),
          ),
          Positioned(
            top: 50,
            right: 50,
            child: Icon(Icons.bar_chart, size: 22, color: AppColors.coral.withValues(alpha: 0.75)),
          ),
          Positioned(
            bottom: 10,
            child: ShaderMask(
              shaderCallback: (bounds) => AppColors.brandHorizontal.createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: const Icon(Icons.front_hand, size: 90, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Illustration 2: Analyze ──────────────────────────────────────────────────

class _AnalyzeIllustration extends StatelessWidget {
  const _AnalyzeIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 30,
            left: 30,
            child: CustomPaint(
              size: const Size(165, 120),
              painter: const _GradientBubblePainter(tailOnLeft: true),
            ),
          ),
          Positioned(
            top: 100,
            right: 30,
            child: CustomPaint(
              size: const Size(145, 105),
              painter: const _OutlineBubblePainter(),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 30,
            child: Icon(
              Icons.front_hand,
              size: 80,
              color: AppColors.textPrimary.withValues(alpha: 0.85),
            ),
          ),
          Positioned(
            bottom: 8,
            right: 30,
            child: Transform.scale(
              scaleX: -1,
              child: ShaderMask(
                shaderCallback: (bounds) => AppColors.brandHorizontal.createShader(bounds),
                blendMode: BlendMode.srcIn,
                child: const Icon(Icons.front_hand, size: 72, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Illustration 3: Reveal ───────────────────────────────────────────────────

class _RevealIllustration extends StatelessWidget {
  const _RevealIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 20,
            child: CustomPaint(
              size: const Size(220, 180),
              painter: const _GradientBubblePainter(tailOnLeft: false),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Icon(
              Icons.person,
              size: 110,
              color: AppColors.textPrimary.withValues(alpha: 0.82),
            ),
          ),
          Positioned(
            top: 55,
            right: 68,
            child: ShaderMask(
              shaderCallback: (bounds) => AppColors.brand.createShader(bounds),
              blendMode: BlendMode.srcIn,
              child: const Icon(Icons.edit, size: 26, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
