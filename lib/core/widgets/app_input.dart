import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';

/// Bold label shown above an input.
class AppFieldLabel extends StatelessWidget {
  const AppFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.heading(const TextStyle(fontSize: 14)),
    );
  }
}

/// Shared decoration for text fields and dropdowns.
InputDecoration appInputDecoration({String? hint, Widget? suffixIcon}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppSizes.radius),
    borderSide: const BorderSide(color: AppColors.line),
  );

  return InputDecoration(
    hintText: hint,
    suffixIcon: suffixIcon,
    hintStyle: AppTextStyles.body(const TextStyle(fontSize: 14))
        .copyWith(color: AppColors.muted),
    filled: true,
    fillColor: AppColors.surface,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSizes.pageGutter,
      vertical: AppSizes.fieldVerticalPadding,
    ),
    border: border,
    enabledBorder: border,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radius),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: AppSizes.focusBorderWidth,
      ),
    ),
  );
}
