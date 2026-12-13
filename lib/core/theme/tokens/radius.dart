import 'package:flutter/material.dart';
import 'package:daftare/core/theme/tokens/sizes.dart';

/// Corner radii. The control radius used across Daftare is [md] (12).
abstract final class UIRadiusToken {
  static const double sm = 8;
  static const double md = UISize.radius;
  static const double lg = 16;
  static const double pill = 999;
}

/// Design system radii. Access via [UI.radius].
class UIRadius {
  const UIRadius();

  double get sm => UIRadiusToken.sm;
  double get md => UIRadiusToken.md;
  double get lg => UIRadiusToken.lg;

  BorderRadius get rounded2 =>
      const BorderRadius.all(Radius.circular(UIRadiusToken.sm));
  BorderRadius get rounded3 =>
      const BorderRadius.all(Radius.circular(UIRadiusToken.md));
  BorderRadius get rounded4 =>
      const BorderRadius.all(Radius.circular(UIRadiusToken.lg));
  BorderRadius get pill =>
      const BorderRadius.all(Radius.circular(UIRadiusToken.pill));
}
