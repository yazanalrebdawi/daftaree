import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography from the Figma "Typography / live local styles" section:
/// - Cairo Bold: Arabic headings
/// - Tajawal Regular: Arabic body text
/// - Inter SemiBold: Latin financial digits (amounts)
abstract final class AppTextStyles {
  static TextStyle heading(TextStyle base) => GoogleFonts.cairo(
        textStyle: base,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      );

  static TextStyle body(TextStyle base) => GoogleFonts.tajawal(
        textStyle: base,
        fontWeight: FontWeight.w400,
        color: AppColors.ink,
      );

  static TextStyle amount(TextStyle base) => GoogleFonts.inter(
        textStyle: base,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      );
}
