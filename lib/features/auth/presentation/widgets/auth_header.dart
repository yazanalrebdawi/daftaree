import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_assets.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';

/// App name on the start side and logo on the end side, as in the design.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          AppStrings.appName,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Container(
          width: AppSizes.logoBoxSize,
          height: AppSizes.logoBoxSize,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          alignment: Alignment.center,
          child: Image.asset(
            AppAssets.rasterWalletChart,
            width: AppSizes.logoIconSize,
            height: AppSizes.logoIconSize,
          ),
        ),
      ],
    );
  }
}
