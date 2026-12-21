import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_type_selector.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/new_movement_choices.dart';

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
    required this.incomeCategory,
    required this.onIncomeCategoryChanged,
    required this.expenseCategory,
    required this.onExpenseCategoryChanged,
    required this.customers,
    required this.customerName,
    required this.onCustomerChanged,
    required this.date,
    required this.onPickDate,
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
  final IncomeCategory incomeCategory;
  final ValueChanged<IncomeCategory> onIncomeCategoryChanged;
  final ExpenseCategory expenseCategory;
  final ValueChanged<ExpenseCategory> onExpenseCategoryChanged;
  final List<String> customers;
  final String customerName;
  final ValueChanged<String> onCustomerChanged;
  final DateTime date;
  final VoidCallback onPickDate;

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
            _IncomeCategories(
              category: incomeCategory,
              onChanged: onIncomeCategoryChanged,
            ),
            const SizedBox(height: 16),
            _CustomerDropdown(
              customers: customers,
              customerName: customerName,
              onChanged: onCustomerChanged,
            ),
            const SizedBox(height: 12),
            _MovementDateField(date: date, onPick: onPickDate),
          ] else if (type == MovementType.expense) ...[
            const SizedBox(height: 16),
            _ExpenseCategories(
              category: expenseCategory,
              onChanged: onExpenseCategoryChanged,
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
            MovementChoice(
              label: AppStrings.sypShort,
              selected: currency == MovementCurrency.syp,
              onTap: () => onCurrencyChanged(MovementCurrency.syp),
            ),
            const SizedBox(width: 8),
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

class _IncomeCategories extends StatelessWidget {
  const _IncomeCategories({
    required this.category,
    required this.onChanged,
  });

  final IncomeCategory category;
  final ValueChanged<IncomeCategory> onChanged;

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
            for (final item in IncomeCategory.values)
              MovementChoice(
                label: incomeCategoryLabel(item),
                selected: item == category,
                filled: true,
                onTap: () => onChanged(item),
              ),
          ],
        ),
      ],
    );
  }
}

class _ExpenseCategories extends StatelessWidget {
  const _ExpenseCategories({
    required this.category,
    required this.onChanged,
  });

  final ExpenseCategory category;
  final ValueChanged<ExpenseCategory> onChanged;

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
            for (final item in ExpenseCategory.values)
              MovementChoice(
                label: expenseCategoryLabel(item),
                selected: item == category,
                filled: true,
                onTap: () => onChanged(item),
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
  });

  final List<String> customers;
  final String customerName;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppDropdown<String>(
      label: AppStrings.movementCustomerLabel,
      items: customers,
      value: customers.contains(customerName) ? customerName : null,
      itemLabel: (name) => name,
      onChanged: (name) {
        if (name == null) return;
        onChanged(name);
      },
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
  final cents = centsFromAmount(raw);
  if (cents == null) {
    return currency == MovementCurrency.usd
        ? r'$0.00'
        : '0 ${AppStrings.sypShort}';
  }
  if (currency == MovementCurrency.usd) return formatUsd(cents);

  final whole = cents ~/ 100;
  return '$whole ${AppStrings.sypShort}';
}

/// Parses a typed amount into cents. Returns null when it is missing or not positive.
int? centsFromAmount(String raw) {
  final normalized = raw.trim().replaceAll(',', '.');
  final value = double.tryParse(normalized);
  if (value == null || value <= 0) return null;
  return (value * 100).round();
}
