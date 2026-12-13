import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/theme/ui.dart';

class _ButtonStyleConfig {
  const _ButtonStyleConfig({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.disabledBackgroundColor,
    required this.disabledForegroundColor,
    this.isOutlined = false,
  });

  final Color backgroundColor,
      foregroundColor,
      disabledBackgroundColor,
      disabledForegroundColor;
  final bool isOutlined;

  static final primary = _ButtonStyleConfig(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.surface,
    disabledBackgroundColor: AppColors.primary.withValues(alpha: 0.4),
    disabledForegroundColor: AppColors.surface,
  );

  static final outlined = _ButtonStyleConfig(
    backgroundColor: Colors.transparent,
    foregroundColor: AppColors.primary,
    disabledBackgroundColor: Colors.transparent,
    disabledForegroundColor: AppColors.muted,
    isOutlined: true,
  );
}

class _BaseButton extends StatelessWidget {
  const _BaseButton({
    required this.label,
    required this.styleConfig,
    this.onPressed,
    this.isLoading = false,
    this.expanded = false,
    this.width,
    this.height,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderRadius,
    this.labelStyle,
    this.validate,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool Function()? validate;
  final _ButtonStyleConfig styleConfig;
  final bool isLoading, expanded;
  final double? width, height, borderRadius;
  final Color? backgroundColor, foregroundColor, borderColor;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    final button = _ButtonSurface(
      label: label,
      onPressed: onPressed,
      validate: validate,
      styleConfig: styleConfig,
      isLoading: isLoading,
      expanded: expanded,
      width: width,
      height: height,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
      labelStyle: labelStyle,
    );

    if (width != null) {
      return SizedBox(width: width, child: button);
    }

    if (expanded) {
      return SizedBox(width: double.infinity, child: button);
    }

    return button;
  }
}

class _ButtonSurface extends StatelessWidget {
  const _ButtonSurface({
    required this.label,
    required this.styleConfig,
    required this.isLoading,
    required this.expanded,
    this.onPressed,
    this.width,
    this.height,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.borderRadius,
    this.labelStyle,
    this.validate,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool Function()? validate;
  final _ButtonStyleConfig styleConfig;
  final bool isLoading, expanded;
  final double? width, height, borderRadius;
  final Color? backgroundColor, foregroundColor, borderColor;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    final effectiveBackground = backgroundColor ?? styleConfig.backgroundColor;
    final effectiveForeground = foregroundColor ?? styleConfig.foregroundColor;
    final effectiveRadius = borderRadius ?? AppSizes.radius;
    final effectiveHeight = height ?? AppSizes.controlHeight;
    final isFullWidth = expanded || width == double.infinity;

    return SizedBox(
      height: effectiveHeight,
      child: ElevatedButton(
        onPressed: isLoading ? null : _pressAction(onPressed, validate),
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackground,
          foregroundColor: effectiveForeground,
          disabledBackgroundColor: styleConfig.disabledBackgroundColor,
          disabledForegroundColor: styleConfig.disabledForegroundColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          minimumSize: Size(
            isFullWidth ? double.infinity : 0,
            effectiveHeight,
          ),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.buttonHorizontalPadding,
            vertical: AppSizes.buttonVerticalPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(effectiveRadius),
            side: styleConfig.isOutlined || borderColor != null
                ? BorderSide(
                    color: borderColor ?? AppColors.primary,
                    width: AppSizes.focusBorderWidth,
                  )
                : BorderSide.none,
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: AppSizes.spinnerSize,
                width: AppSizes.spinnerSize,
                child: CircularProgressIndicator.adaptive(
                  strokeWidth: 2,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(effectiveForeground),
                ),
              )
            : Text(
                label,
                style: labelStyle ??
                    UI.typography
                        .heading(const TextStyle(fontSize: 16))
                        .copyWith(color: effectiveForeground),
              ),
      ),
    );
  }
}

/// Design-system button with two variants: [primary] and [outlined].
class UIButton {
  UIButton._();

  /// Filled primary button.
  static Widget primary({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool expanded = false,
    double? width,
    double? height,
    Color? backgroundColor,
    Color? foregroundColor,
    TextStyle? labelStyle,
    bool Function()? validate,
  }) {
    return _BaseButton(
      label: label,
      onPressed: onPressed,
      validate: validate,
      styleConfig: _ButtonStyleConfig.primary,
      isLoading: isLoading,
      expanded: expanded,
      width: width,
      height: height,
      backgroundColor: backgroundColor ?? AppColors.primary,
      foregroundColor: foregroundColor,
      labelStyle: labelStyle,
    );
  }

  /// Outlined button with transparent background.
  static Widget outlined({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    bool expanded = false,
    double? width,
    double? height,
    Color? backgroundColor,
    Color? foregroundColor,
    Color? borderColor,
    double? borderRadius,
    TextStyle? labelStyle,
    bool Function()? validate,
  }) {
    return _BaseButton(
      label: label,
      onPressed: onPressed,
      validate: validate,
      styleConfig: _ButtonStyleConfig.outlined,
      isLoading: isLoading,
      expanded: expanded,
      width: width,
      height: height,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      borderColor: borderColor,
      borderRadius: borderRadius,
      labelStyle: labelStyle,
    );
  }
}

/// Runs [validate] before [onPressed]. A false result blocks the press.
VoidCallback? _pressAction(VoidCallback? onPressed, bool Function()? validate) {
  if (onPressed == null) return null;
  if (validate == null) return onPressed;
  return () {
    if (validate()) onPressed();
  };
}
