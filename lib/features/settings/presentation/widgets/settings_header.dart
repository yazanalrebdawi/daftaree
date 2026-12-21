import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

class SettingsHeader extends StatelessWidget {
  const SettingsHeader({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            AppStrings.settingsTitle,
            style: UI.typography.headlineSmall,
          ),
        ),
        GestureDetector(
          onTap: onBack,
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.line),
            ),
            child: Icon(
              Icons.arrow_back,
              color: AppColors.ink,
              size: UI.sizes.iconSm,
            ),
          ),
        ),
      ],
    );
  }
}
