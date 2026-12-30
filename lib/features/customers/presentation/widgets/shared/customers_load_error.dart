import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/ui_button.dart';

class CustomersLoadError extends StatelessWidget {
  const CustomersLoadError({
    required this.message,
    required this.onRetry,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: UI.typography.bodyMedium.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          UIButton.primary(
            label: AppStrings.customersRetry,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}
