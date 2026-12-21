import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/theme/ui.dart';

/// Bold label shown above an input.
class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: UI.typography.heading(const TextStyle(fontSize: 14)),
    );
  }
}

/// Shared decoration for text fields and dropdowns.
InputDecoration appInputDecoration({
  String? hint,
  Widget? prefixIcon,
  Widget? suffixIcon,
  String? errorText,
  String? helperText,
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppSizes.radius),
    borderSide: const BorderSide(color: AppColors.line),
  );

  return InputDecoration(
    hintText: hint,
    errorText: errorText,
    errorMaxLines: 2,
    helperText: helperText,
    helperMaxLines: 2,
    helperStyle:
        UI.typography.labelSmall.copyWith(color: AppColors.muted),
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    hintStyle: UI.typography
        .body(const TextStyle(fontSize: 14))
        .copyWith(color: AppColors.muted),
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSizes.pageGutter,
      vertical: AppSizes.fieldVerticalPadding,
    ),
    border: border,
    enabledBorder: border,
    disabledBorder: border,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radius),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: AppSizes.focusBorderWidth,
      ),
    ),
  );
}
