import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/di/service_locator.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_text_field.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/customers_enums.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customer_details/customer_details_state.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';

/// Body of the receive payment sheet. Saving records a cash payment.
class ReceivePaymentForm extends StatefulWidget {
  const ReceivePaymentForm({required this.customer, super.key});

  final CustomerModel customer;

  @override
  State<ReceivePaymentForm> createState() => _ReceivePaymentFormState();
}

class _ReceivePaymentFormState extends State<ReceivePaymentForm> {
  final _amountController = TextEditingController();
  // Starts with the shop's default currency (was always USD).
  var _currency = di<DisplayCurrencyController>().defaultCurrency;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() => setState(() {}));
  }

  /// The typed amount in USD cents at today's rate (display only).
  int _paidCents(DisplayCurrencyController money) {
    final typed = double.tryParse(_amountController.text.trim());
    return typed == null ? 0 : money.usdCentsOf(typed, _currency);
  }

  void _submit() {
    final amount = _amountController.text.trim();
    if (amount.isEmpty) return;
    context.read<CustomerDetailsBloc>().add(
          CustomerPaymentRequested(
            amount: amount,
            currency: movementCurrencyCode(_currency),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final money = context.money;
    final owedCents = usdCentsFromDecimal(widget.customer.balanceUsd);
    final remainingCents = math.max(0, owedCents - _paidCents(money));

    return BlocListener<CustomerDetailsBloc, CustomerDetailsState>(
      listenWhen: (previous, current) {
        final paid =
            current.success == CustomerDetailsSuccess.paymentRecorded &&
                previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage;
        return paid || failed;
      },
      listener: (context, state) {
        if (state.success == CustomerDetailsSuccess.paymentRecorded) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      child: Column(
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
                  style: UI.typography.labelMedium
                      .copyWith(color: AppColors.accent),
                ),
                Text(
                  money.formatIn(_currency, owedCents),
                  textDirection: TextDirection.ltr,
                  style: UI.typography
                      .amount(const TextStyle(fontSize: 18))
                      .copyWith(color: AppColors.accent),
                ),
              ],
            ),
          ),
          if (money.dualEnabled) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: MovementChoice(
                    label: AppStrings.sypShort,
                    selected: _currency == MovementCurrency.syp,
                    expanded: true,
                    onTap: () =>
                        setState(() => _currency = MovementCurrency.syp),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: MovementChoice(
                    label: AppStrings.usdCode,
                    selected: _currency == MovementCurrency.usd,
                    expanded: true,
                    onTap: () =>
                        setState(() => _currency = MovementCurrency.usd),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),
          AppTextField(
            label: AppStrings.paymentAmountLabel,
            hint: AppStrings.paymentAmountHint,
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          const SizedBox(height: 12),
          Text(
            '${AppStrings.paymentRemainingAfter} ${money.formatIn(_currency, remainingCents)}',
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.end,
            style: UI.typography.labelMedium.copyWith(color: AppColors.accent),
          ),
          const SizedBox(height: 16),
          LoadingButtonBlocBuilder<CustomerDetailsBloc, CustomerDetailsState>(
            isLoadingFromState: (state) => state.isPaying,
            label: AppStrings.savePayment,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}
