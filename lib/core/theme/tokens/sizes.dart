/// Numeric size tokens. Access the same values through [UI.sizes].
abstract final class UISize {
  static const double pageGutter = 16;
  static const double radius = 12;
  static const double controlHeight = 52;
  static const double fieldVerticalPadding = 14;
  static const double buttonHorizontalPadding = 16;
  static const double buttonVerticalPadding = 12;
  static const double spinner = 24;
  static const double focusBorderWidth = 1.5;
  static const double logoBox = 48;
  static const double logoIcon = 28;

  static const double iconSm = 16;
  static const double iconMd = 24;
  static const double iconLg = 32;
}

/// Design system sizes. Access via [UI.sizes].
class UISizes {
  const UISizes();

  double get pageGutter => UISize.pageGutter;
  double get radius => UISize.radius;
  double get controlHeight => UISize.controlHeight;
  double get fieldVerticalPadding => UISize.fieldVerticalPadding;
  double get buttonHorizontal => UISize.buttonHorizontalPadding;
  double get buttonVertical => UISize.buttonVerticalPadding;
  double get spinner => UISize.spinner;
  double get focusBorderWidth => UISize.focusBorderWidth;
  double get logoBox => UISize.logoBox;
  double get logoIcon => UISize.logoIcon;
  double get iconSm => UISize.iconSm;
  double get iconMd => UISize.iconMd;
  double get iconLg => UISize.iconLg;
}
