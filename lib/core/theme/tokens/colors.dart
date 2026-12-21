import 'package:flutter/material.dart';

/// Central color tokens for Daftare, taken from the Figma
/// "Colors / semantic variables" section.
///
/// Dark-mode values are not in the design yet. See AppTheme.dark.
abstract final class UIColor {
  // Brand
  static const Color primary = Color(0xFF1F4B3F); // green
  static const Color accent = Color(0xFFA65D32); // copper
  static const Color primaryTint = Color(0xFFEAF1EC);
  static const Color accentTint = Color(0xFFF7EDE4);
  static const Color loss = Color(0xFFFF6B5A);

  // Neutrals
  static const Color ink = Color(0xFF2C2A28); // primary text
  static const Color muted = Color(0xFF706E67); // secondary text, icons
  static const Color line = Color(0xFFE4DFD4); // borders, dividers

  // Surfaces
  static const Color paper = Color(0xFFF7F3EC); // app background
  static const Color surface = Color(0xFFFFFFFF); // cards, inputs
  static const Color transparent = Colors.transparent;
}

typedef AppColors = UIColor;

/// Design system colors. Access via [UI.colors].
class UIColors {
  const UIColors();

  Color get primary => UIColor.primary;
  Color get accent => UIColor.accent;
  Color get primaryTint => UIColor.primaryTint;
  Color get accentTint => UIColor.accentTint;
  Color get loss => UIColor.loss;
  Color get ink => UIColor.ink;
  Color get muted => UIColor.muted;
  Color get line => UIColor.line;
  Color get paper => UIColor.paper;
  Color get surface => UIColor.surface;
  Color get transparent => UIColor.transparent;
}
