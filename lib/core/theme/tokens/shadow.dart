import 'package:flutter/material.dart';
import 'package:daftare/core/theme/tokens/colors.dart';

/// Elevation shadows built from the ink color.
class UIShadow {
  const UIShadow();

  List<BoxShadow> get card => [
        BoxShadow(
          color: UIColor.ink.withValues(alpha: 0.06),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ];
}
