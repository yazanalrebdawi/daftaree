import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

/// Rotated ملغاة mark drawn over a voided invoice total.
class InvoiceVoidStamp extends StatelessWidget {
  const InvoiceVoidStamp({super.key});

  static const double _tiltRadians = -0.45;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Transform.rotate(
        angle: _tiltRadians,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.paper.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(AppSizes.radius),
            border: Border.all(color: AppColors.muted, width: 2),
          ),
          child: Text(
            AppStrings.invoiceVoided,
            style: UI.typography.titleLarge.copyWith(color: AppColors.muted),
          ),
        ),
      ),
    );
  }
}
