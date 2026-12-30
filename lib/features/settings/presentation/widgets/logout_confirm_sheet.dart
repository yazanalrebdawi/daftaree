import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';

class LogoutConfirmSheet extends StatelessWidget {
  const LogoutConfirmSheet({required this.onConfirm, super.key});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UIButton.primary(
          label: AppStrings.logout,
          expanded: true,
          onPressed: () {
            Navigator.of(context).pop();
            onConfirm();
          },
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              AppStrings.logoutConfirmBack,
              textAlign: TextAlign.center,
              style: UI.typography.titleMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
