import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/app_colors.dart';
import 'package:daftare/core/theme/app_text_styles.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';

/// Body of the exchange rate sheet. Saving is wired when the rate is stored.
class ExchangeRateForm extends StatefulWidget {
  const ExchangeRateForm({required this.sypPerUsd, super.key});

  final int sypPerUsd;

  @override
  State<ExchangeRateForm> createState() => _ExchangeRateFormState();
}

class _ExchangeRateFormState extends State<ExchangeRateForm> {
  late final TextEditingController _rateController =
      TextEditingController(text: widget.sypPerUsd.toString());

  @override
  void dispose() {
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.primaryTint,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            formatExchangeRate(widget.sypPerUsd),
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: AppTextStyles.amount(const TextStyle(fontSize: 16)),
          ),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.exchangeRateFieldLabel,
          controller: _rateController,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.exchangeRateNote,
          style: textTheme.labelSmall?.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Text(
            AppStrings.exchangeRateInfo,
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
        ),
        const SizedBox(height: 16),
        UIButton.primary(
          label: AppStrings.saveExchangeRate,
          expanded: true,
          onPressed: () {},
        ),
      ],
    );
  }
}
