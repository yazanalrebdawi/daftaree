import 'package:flutter/material.dart';

import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_input.dart';

/// Material 3 themes for Daftare.
///
/// Light uses the Figma palette. Dark is TEMPORARY: it derives its scheme from
/// the brand primary until the design has dark-mode values.
abstract final class AppTheme {
  static InputDecoration searchFieldDecoration({
    String? hintText,
    Widget? suffixIcon,
    String? errorText,
  }) {
    return appInputDecoration(
      hint: hintText,
      suffixIcon: suffixIcon,
      errorText: errorText,
    );
  }

  static Color searchFieldIconColor() => AppColors.muted;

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

    return base.copyWith(
      scaffoldBackgroundColor: background,
      textTheme: base.textTheme.copyWith(
        displayLarge: UI.typography.displayLarge,
        displayMedium: UI.typography.displayMedium,
        displaySmall: UI.typography.displaySmall,
        headlineLarge: UI.typography.headlineLarge,
        headlineMedium: UI.typography.headlineMedium,
        headlineSmall: UI.typography.headlineSmall,
        titleLarge: UI.typography.titleLarge,
        titleMedium: UI.typography.titleMedium,
        titleSmall: UI.typography.titleSmall,
        bodyLarge: UI.typography.bodyLarge,
        bodyMedium: UI.typography.bodyMedium,
        bodySmall: UI.typography.bodySmall,
        labelLarge: UI.typography.labelLarge,
        labelMedium: UI.typography.labelMedium,
        labelSmall: UI.typography.labelSmall,
      ),
    );
  }
}
