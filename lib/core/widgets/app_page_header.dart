import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

/// Page title on the start side and the app name on the other side, as in the design.
class AppPageHeader extends StatelessWidget {
  const AppPageHeader({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: UI.typography.headlineSmall),
        Text(
          AppStrings.appName,
          style: UI.typography.labelLarge.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
