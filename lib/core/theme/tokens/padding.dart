import 'package:flutter/material.dart';
import 'package:daftare/core/theme/tokens/sizes.dart';

/// Spacing scale and control padding. Access via [UI.spacing].
class UISpacing {
  const UISpacing();

  double get xxs => 4;
  double get xs => 8;
  double get sm => 12;
  double get md => 16;
  double get lg => 24;
  double get xl => 32;
  double get xxl => 40;

  double get page => UISize.pageGutter;
  double get buttonHorizontal => UISize.buttonHorizontalPadding;
  double get buttonVertical => UISize.buttonVerticalPadding;
  double get inputHorizontal => UISize.pageGutter;
  double get inputVertical => UISize.fieldVerticalPadding;
}

/// Edge insets built from [UISpacing]. Access via [UI.padding].
class UIPadding {
  const UIPadding();

  EdgeInsets get page => const EdgeInsets.all(UISize.pageGutter);

  EdgeInsets get button => const EdgeInsets.symmetric(
        horizontal: UISize.buttonHorizontalPadding,
        vertical: UISize.buttonVerticalPadding,
      );

  EdgeInsets get input => const EdgeInsets.symmetric(
        horizontal: UISize.pageGutter,
        vertical: UISize.fieldVerticalPadding,
      );
}
