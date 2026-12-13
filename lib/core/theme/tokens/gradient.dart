import 'package:flutter/material.dart';
import 'package:daftare/core/theme/tokens/colors.dart';

/// Gradients from the existing palette.
class UIGradient {
  const UIGradient();

  LinearGradient get primarySoft => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [UIColor.primaryTint, UIColor.surface],
      );
}
