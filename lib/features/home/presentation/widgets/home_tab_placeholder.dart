import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';

/// Stands in for tabs whose screens are not built yet.
class HomeTabPlaceholder extends StatelessWidget {
  const HomeTabPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        AppStrings.comingSoon,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.muted,
            ),
      ),
    );
  }
}
