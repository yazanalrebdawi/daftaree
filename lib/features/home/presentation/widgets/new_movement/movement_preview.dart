import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/home/helpers/movement_amount.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_type_selector.dart';
import 'package:daftare/features/transactions/data/models/category_model.dart';

/// The review card under the note. Its body follows the selected type.
class MovementPreview extends StatelessWidget {
  const MovementPreview({
    required this.type,
    required this.onTypeChanged,
    required this.amountController,
    required this.amountError,
    required this.currency,
    required this.onCurrencyChanged,
    required this.paymentMethod,
    required this.onPaymentMethodChanged,
    required this.categories,
    required this.categoryKey,
    required this.onCategoryChanged,
    required this.customers,
    required this.customerName,
    required this.onCustomerChanged,
    required this.date,
    required this.onPickDate,
    this.customerHint,
    this.onAddCustomer,
    super.key,
  });

  final MovementType type;
  final ValueChanged<MovementType> onTypeChanged;
  final TextEditingController amountController;
  final String? amountError;
  final MovementCurrency currency;
  final ValueChanged<MovementCurrency> onCurrencyChanged;
  final PaymentMethod paymentMethod;
  final ValueChanged<PaymentMethod> onPaymentMethodChanged;
  final List<CategoryModel> categories;
  final String? categoryKey;
  final ValueChanged<String> onCategoryChanged;
  final List<String> customers;
  final String customerName;
  final ValueChanged<String> onCustomerChanged;
  final DateTime date;
  final VoidCallback onPickDate;
  final String? customerHint;
  final VoidCallback? onAddCustomer;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _PreviewHeader(),
          const SizedBox(height: 12),
          MovementTypeSelector(type: type, onChanged: onTypeChanged),
          const SizedBox(height: 16),
          _AmountSection(
            controller: amountController,
            errorText: amountError,
            currency: currency,
            onCurrencyChanged: onCurrencyChanged,
          ),
          if (type == MovementType.income) ...[
            const SizedBox(height: 16),
            _PaymentMethodSection(
              paymentMethod: paymentMethod,
              onChanged: onPaymentMethodChanged,
            ),
            const SizedBox(height: 16),
            _CategoryChoices(
              categories: categories,
              categoryKey: categoryKey,
              onChanged: onCategoryChanged,
            ),
            const SizedBox(height: 16),
            _CustomerDropdown(
              customers: customers,
              customerName: customerName,
              onChanged: onCustomerChanged,
              hint: customerHint,
              onAddCustomer: onAddCustomer,
            ),
            const SizedBox(height: 12),
            _MovementDateField(date: date, onPick: onPickDate),
          ] else if (type == MovementType.expense) ...[
            const SizedBox(height: 16),
            _CategoryChoices(
              categories: categories,
              categoryKey: categoryKey,
              onChanged: onCategoryChanged,
            ),
            const SizedBox(height: 16),
            const _ExpenseNote(),
            const SizedBox(height: 12),
            _MovementDateField(date: date, onPick: onPickDate),
          ] else ...[
            const SizedBox(height: 16),
            _CustomerDropdown(
              customers: customers,
              customerName: customerName,
              onChanged: onCustomerChanged,
              hint: customerHint,
              onAddCustomer: onAddCustomer,
            ),
            const SizedBox(height: 12),
            _MovementDateField(date: date, onPick: onPickDate),
          ],
        ],
      ),
    );
  }
}

class _PreviewHeader extends StatelessWidget {
  const _PreviewHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle_outline,
          color: AppColors.primary,
          size: UISize.iconSm,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            AppStrings.movementPreviewTitle,
            style: UI.typography.labelLarge.copyWith(color: AppColors.primary),
          ),
        ),
        Text(
          AppStrings.movementPreviewHint,
          style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}

class _AmountSection extends StatelessWidget {
  const _AmountSection({
    required this.controller,
    required this.errorText,
    required this.currency,
    required this.onCurrencyChanged,
  });

  final TextEditingController controller;
  final String? errorText;
  final MovementCurrency currency;
  final ValueChanged<MovementCurrency> onCurrencyChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.movementAmountLabel,
          style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Dual currency off: only the movement's currency, no switching.
            if (context.money.dualEnabled ||
                currency == MovementCurrency.syp)
              MovementChoice(
                label: AppStrings.sypShort,
                selected: currency == MovementCurrency.syp,
                onTap: () => onCurrencyChanged(MovementCurrency.syp),
              ),
            if (context.money.dualEnabled) const SizedBox(width: 8),
            if (context.money.dualEnabled ||
                currency == MovementCurrency.usd)
              MovementChoice(
                label: AppStrings.usdCode,
                selected: currency == MovementCurrency.usd,
                onTap: () => onCurrencyChanged(MovementCurrency.usd),
              ),
            const Spacer(),
            Text(
              _previewAmount(controller.text, currency),
              textDirection: TextDirection.ltr,
              style: UI.typography.amount(const TextStyle(fontSize: 28)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: UI.typography.bodyMedium,
          decoration: appInputDecoration(
            hint: '0.00',
            errorText: errorText,
          ),
        ),
      ],
    );
  }
}

class _PaymentMethodSection extends StatelessWidget {
  const _PaymentMethodSection({
    required this.paymentMethod,
    required this.onChanged,
  });

  final PaymentMethod paymentMethod;
  final ValueChanged<PaymentMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.movementPaymentMethodLabel,
          style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: MovementChoice(
                label: AppStrings.movementPayCash,
                selected: paymentMethod == PaymentMethod.cash,
                onTap: () => onChanged(PaymentMethod.cash),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MovementChoice(
                label: AppStrings.movementPayCredit,
                selected: paymentMethod == PaymentMethod.credit,
                onTap: () => onChanged(PaymentMethod.credit),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CategoryChoices extends StatelessWidget {
  const _CategoryChoices({
    required this.categories,
    required this.categoryKey,
    required this.onChanged,
  });

  final List<CategoryModel> categories;
  final String? categoryKey;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.movementCategoryLabel,
          style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final item in categories)
              MovementChoice(
                label: item.label,
                selected: item.key == categoryKey,
                filled: true,
                onTap: () => onChanged(item.key),
              ),
          ],
        ),
      ],
    );
  }
}

class _CustomerDropdown extends StatelessWidget {
  const _CustomerDropdown({
    required this.customers,
    required this.customerName,
    required this.onChanged,
    this.hint,
    this.onAddCustomer,
  });

  final List<String> customers;
  final String customerName;
  final ValueChanged<String> onChanged;
  final String? hint;
  final VoidCallback? onAddCustomer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppDropdown<String>(
          label: AppStrings.movementCustomerLabel,
          items: customers,
          value: customers.contains(customerName) ? customerName : null,
          itemLabel: (name) => name,
          onChanged: (name) {
            if (name == null) return;
            onChanged(name);
          },
        ),
        if (hint != null && hint!.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            hint!,
            style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
          ),
        ],
        if (onAddCustomer != null) ...[
          const SizedBox(height: 8),
          UIButton.outlined(
            label: AppStrings.addCustomer,
            expanded: true,
            onPressed: onAddCustomer,
          ),
        ],
      ],
    );
  }
}

class _ExpenseNote extends StatelessWidget {
  const _ExpenseNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Text(
        AppStrings.movementExpenseNote,
        style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
      ),
    );
  }
}

class _MovementDateField extends StatelessWidget {
  const _MovementDateField({required this.date, required this.onPick});

  final DateTime date;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.movementDateLabel,
          style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onPick,
          child: InputDecorator(
            decoration: appInputDecoration(
              prefixIcon: const Icon(
                Icons.calendar_today_outlined,
                color: AppColors.muted,
              ),
            ),
            child: Text(
              formatMovementDate(date, DateTime.now()),
              style: UI.typography.bodyMedium,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppStrings.movementDateFutureNote,
          style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}

String _previewAmount(String raw, MovementCurrency currency) {
  final cents = hundredthsFromAmount(raw);
  if (cents == null) {
    return currency == MovementCurrency.usd
        ? r'$0.00'
        : '0 ${AppStrings.sypShort}';
  }
  if (currency == MovementCurrency.usd) return formatUsd(cents);

  final whole = cents ~/ 100;
  return '$whole ${AppStrings.sypShort}';
}
