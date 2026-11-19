import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/ui_button.dart';

class InvoiceShareSection extends StatelessWidget {
  const InvoiceShareSection({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          AppStrings.shareDirectlyHint,
          style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            // Sharing and PDF export are wired when the invoice Bloc is added.
            Expanded(
              child: UIButton.primary(
                label: AppStrings.shareWhatsApp,
                expanded: true,
                onPressed: () {},
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: UIButton.outlined(
                label: AppStrings.exportPdf,
                expanded: true,
                onPressed: () {},
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          decoration: BoxDecoration(
            color: AppColors.primaryTint,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            AppStrings.printReadyNote,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}
