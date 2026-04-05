import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color purple = Color(0xFF7B2FBE);
  static const Color coral = Color(0xFFD94040);
  static const Color orange = Color(0xFFF09500);

  static const Color background = Color(0xFFF4F4F4);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF999999);
  static const Color indicatorInactive = Color(0xFFD4D4D4);

  static const List<Color> brandStops = [purple, coral, orange];

  static const LinearGradient brand = LinearGradient(
    colors: brandStops,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient brandHorizontal = LinearGradient(
    colors: brandStops,
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
