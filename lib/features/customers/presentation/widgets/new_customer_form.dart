import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';

/// Body of the add customer sheet. Saving is wired when the customer Bloc is added.
class NewCustomerForm extends StatelessWidget {
  const NewCustomerForm({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: AppStrings.customerNameLabel,
          hint: AppStrings.customerNameHint,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.customerPhoneLabel,
          hint: AppStrings.customerPhoneHint,
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          decoration: BoxDecoration(
            color: AppColors.primaryTint,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            AppStrings.newCustomerNote,
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
        ),
        const SizedBox(height: 16),
        UIButton.primary(
          label: AppStrings.addCustomerSubmit,
          expanded: true,
          onPressed: () {},
        ),
      ],
    );
  }
}
