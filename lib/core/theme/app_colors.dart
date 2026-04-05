import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color purple = Color(0xFF40009F);
  static const Color pink = Color(0xFFFF004F);
  static const Color yellow = Color(0xFFFFBA00);

  static const Color background = Color(0xFFF4F4F4);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF999999);
  static const Color indicatorInactive = Color(0xFFD4D4D4);

  static const List<Color> brandStops = [purple, pink, yellow];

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
