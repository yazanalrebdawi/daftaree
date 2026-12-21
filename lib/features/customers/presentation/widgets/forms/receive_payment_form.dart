import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';

/// Body of the receive payment sheet. Shows what remains after the amount typed.
/// Saving is wired when the payment is stored.
class ReceivePaymentForm extends StatefulWidget {
  const ReceivePaymentForm({required this.customer, super.key});

  final CustomerModel customer;

  @override
  State<ReceivePaymentForm> createState() => _ReceivePaymentFormState();
}

class _ReceivePaymentFormState extends State<ReceivePaymentForm> {
  final _amountController = TextEditingController();
  PaymentMethod _method = PaymentMethod.cash;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  int get _paidCents {
    final dollars = double.tryParse(_amountController.text.trim());
    return dollars == null ? 0 : (dollars * 100).round();
  }

  @override
  Widget build(BuildContext context) {
    final owedCents = usdCentsFromDecimal(widget.customer.balanceUsd);
    final remainingCents = math.max(0, owedCents - _paidCents);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSizes.pageGutter),
          decoration: BoxDecoration(
            color: AppColors.accentTint,
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.paymentOutstandingNow,
                style:
                    UI.typography.labelMedium.copyWith(color: AppColors.accent),
              ),
              Text(
                formatUsd(owedCents),
                textDirection: TextDirection.ltr,
                style: UI.typography
                    .amount(const TextStyle(fontSize: 18))
                    .copyWith(color: AppColors.accent),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: AppStrings.paymentAmountLabel,
          hint: AppStrings.paymentAmountHint,
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        const SizedBox(height: 16),
        AppDropdown<PaymentMethod>(
          label: AppStrings.paymentMethodFieldLabel,
          items: PaymentMethod.values,
          itemLabel: paymentMethodLabel,
          value: _method,
          onChanged: (method) => setState(() => _method = method ?? _method),
        ),
        const SizedBox(height: 12),
        Text(
          '${AppStrings.paymentRemainingAfter} ${formatUsd(remainingCents)}',
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.end,
          style: UI.typography.labelMedium.copyWith(color: AppColors.accent),
        ),
        const SizedBox(height: 16),
        UIButton.primary(
          label: AppStrings.savePayment,
          expanded: true,
          onPressed: () {},
        ),
      ],
    );
  }
}
