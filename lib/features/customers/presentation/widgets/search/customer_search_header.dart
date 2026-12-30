import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

class CustomerSearchHeader extends StatelessWidget {
  const CustomerSearchHeader({required this.onBack, super.key});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            AppStrings.customerSearchTitle,
            style: UI.typography.titleLarge,
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onBack,
          child: Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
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
