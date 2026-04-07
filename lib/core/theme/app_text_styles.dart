import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle get splashTitle => GoogleFonts.montserrat(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w800,
        letterSpacing: 3.5,
      );

  static TextStyle get splashSubtitle => GoogleFonts.montserrat(
        color: Colors.white70,
        fontSize: 11,
        fontWeight: FontWeight.w400,
        letterSpacing: 2.5,
        height: 1.7,
      );

  static TextStyle get onboardingTitle => GoogleFonts.montserrat(
        color: AppColors.textPrimary,
        fontSize: 19,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.2,
      );

  static TextStyle get onboardingBody => GoogleFonts.montserrat(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.8,
        height: 1.65,
      );

  static TextStyle get buttonLabel => GoogleFonts.montserrat(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 2.5,
      );

  static TextStyle get brandName => GoogleFonts.montserrat(
        color: Colors.white, // replaced by ShaderMask
        fontSize: 24,
        fontWeight: FontWeight.w900,
        letterSpacing: 2.0,
      );

  static TextStyle get emptyState => GoogleFonts.montserrat(
        color: AppColors.textSecondary,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 1.8,
      );

  static TextStyle get inputHint => GoogleFonts.montserrat(
        color: AppColors.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.5,
      );

  static TextStyle get chatText => GoogleFonts.montserrat(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
      );

  static TextStyle get seeMore => GoogleFonts.montserrat(
        color: Colors.white70,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      );

  static TextStyle get screenTitle => GoogleFonts.montserrat(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.5,
      );
}
