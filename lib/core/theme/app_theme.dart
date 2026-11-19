import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// Material 3 themes for Daftare.
///
/// Light uses the Figma palette. Dark is TEMPORARY: it derives its scheme from
/// the brand primary until the design has dark-mode values.
abstract final class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.surface,
      secondary: AppColors.accent,
      onSecondary: AppColors.surface,
      primaryContainer: AppColors.primaryTint,
      secondaryContainer: AppColors.accentTint,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      onSurfaceVariant: AppColors.muted,
      outline: AppColors.line,
      outlineVariant: AppColors.line,
    );

    return _build(scheme, background: AppColors.paper);
  }

  static ThemeData get dark {
    // TODO(figma): replace with the dark-mode palette once it is in Figma.
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    );

    return _build(scheme, background: scheme.surface);
  }

  static ThemeData _build(ColorScheme scheme, {required Color background}) {
    final base = ThemeData(useMaterial3: true, colorScheme: scheme);
    final textTheme = base.textTheme;

    return base.copyWith(
      scaffoldBackgroundColor: background,
      textTheme: textTheme.copyWith(
        displayLarge: AppTextStyles.heading(textTheme.displayLarge!),
        displayMedium: AppTextStyles.heading(textTheme.displayMedium!),
        displaySmall: AppTextStyles.heading(textTheme.displaySmall!),
        headlineLarge: AppTextStyles.heading(textTheme.headlineLarge!),
        headlineMedium: AppTextStyles.heading(textTheme.headlineMedium!),
        headlineSmall: AppTextStyles.heading(textTheme.headlineSmall!),
        titleLarge: AppTextStyles.heading(textTheme.titleLarge!),
        titleMedium: AppTextStyles.heading(textTheme.titleMedium!),
        titleSmall: AppTextStyles.heading(textTheme.titleSmall!),
        bodyLarge: AppTextStyles.body(textTheme.bodyLarge!),
        bodyMedium: AppTextStyles.body(textTheme.bodyMedium!),
        bodySmall: AppTextStyles.body(textTheme.bodySmall!),
        labelLarge: AppTextStyles.body(textTheme.labelLarge!),
        labelMedium: AppTextStyles.body(textTheme.labelMedium!),
        labelSmall: AppTextStyles.body(textTheme.labelSmall!),
      ),
    );
  }
}
