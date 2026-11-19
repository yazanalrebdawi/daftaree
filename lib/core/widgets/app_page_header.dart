import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';

/// Page title on the start side and the app name on the other side, as in the design.
class AppPageHeader extends StatelessWidget {
  const AppPageHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: textTheme.headlineSmall),
        Text(
          AppStrings.appName,
          style: textTheme.labelLarge?.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
