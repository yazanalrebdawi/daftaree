import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:daftare/core/theme/tokens/colors.dart';

/// Typography from the Figma "Typography / live local styles" section:
/// - Cairo Bold: Arabic headings
/// - Tajawal Regular: Arabic body text
/// - Inter SemiBold: Latin financial digits (amounts)
///
/// Use it through the `UI.typography` token. Sizes match Material 3.
class UITypography {
  const UITypography();

  TextStyle heading(TextStyle base) => GoogleFonts.cairo(
        textStyle: base,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      );

  TextStyle body(TextStyle base) => GoogleFonts.tajawal(
        textStyle: base,
        fontWeight: FontWeight.w400,
        color: AppColors.ink,
      );

  TextStyle amount(TextStyle base) => GoogleFonts.inter(
        textStyle: base,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      );

  TextStyle get displayLarge => heading(
      const TextStyle(fontSize: 57, height: 1.12, letterSpacing: -0.25));

  TextStyle get displayMedium =>
      heading(const TextStyle(fontSize: 45, height: 1.16, letterSpacing: 0));

  TextStyle get displaySmall =>
      heading(const TextStyle(fontSize: 36, height: 1.22, letterSpacing: 0));

  TextStyle get headlineLarge =>
      heading(const TextStyle(fontSize: 32, height: 1.25, letterSpacing: 0));

  TextStyle get headlineMedium =>
      heading(const TextStyle(fontSize: 28, height: 1.29, letterSpacing: 0));

  TextStyle get headlineSmall =>
      heading(const TextStyle(fontSize: 24, height: 1.33, letterSpacing: 0));

  TextStyle get titleLarge =>
      heading(const TextStyle(fontSize: 22, height: 1.27, letterSpacing: 0));

  TextStyle get titleMedium =>
      heading(const TextStyle(fontSize: 16, height: 1.5, letterSpacing: 0.15));

  TextStyle get titleSmall =>
      heading(const TextStyle(fontSize: 14, height: 1.43, letterSpacing: 0.1));

  TextStyle get bodyLarge =>
      body(const TextStyle(fontSize: 16, height: 1.5, letterSpacing: 0.5));

  TextStyle get bodyMedium =>
      body(const TextStyle(fontSize: 14, height: 1.43, letterSpacing: 0.25));

  TextStyle get bodySmall =>
      body(const TextStyle(fontSize: 12, height: 1.33, letterSpacing: 0.4));

  TextStyle get labelLarge =>
      body(const TextStyle(fontSize: 14, height: 1.43, letterSpacing: 0.1));

  TextStyle get labelMedium =>
      body(const TextStyle(fontSize: 12, height: 1.33, letterSpacing: 0.5));

  TextStyle get labelSmall =>
      body(const TextStyle(fontSize: 11, height: 1.45, letterSpacing: 0.5));
}
