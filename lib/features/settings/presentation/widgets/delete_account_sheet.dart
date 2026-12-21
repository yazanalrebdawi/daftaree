import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';

class DeleteAccountSheet extends StatelessWidget {
  const DeleteAccountSheet({required this.onConfirm, super.key});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        UIButton.primary(
          label: AppStrings.deleteAccountAction,
          expanded: true,
          backgroundColor: AppColors.accent,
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
              AppStrings.deleteAccountBack,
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
