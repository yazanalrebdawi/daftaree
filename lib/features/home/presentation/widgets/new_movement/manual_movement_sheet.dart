import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/datasources/sample_customer_data.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_from_entry.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/edit_voice_note.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_preview.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_type_selector.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/new_movement_choices.dart';

/// Values shown in the manual details form.
class ManualMovementDraft {
  const ManualMovementDraft({
    required this.type,
    required this.amountText,
    required this.currency,
    required this.paymentMethod,
    required this.customerName,
    required this.incomeCategory,
    required this.expenseCategory,
    required this.date,
    required this.description,
    this.id,
    this.voicePath,
    this.exchangeRateSyp,
  });

  factory ManualMovementDraft.fromMovement(
    TransactionModel movement, {
    String? voicePath,
  }) {
    final type = movementTypeFromCode(movement.type);
    final isExpense = type == MovementType.expense;
    final category = movement.categoryLabel ?? movement.category;
    return ManualMovementDraft(
      id: movement.id,
      voicePath: voicePath,
      type: type,
      amountText: _amountText(transactionEnteredHundredths(movement)),
      currency: movementCurrencyFromCode(movement.currency),
      paymentMethod: paymentMethodFromCode(movement.paymentMethod),
      customerName: isExpense
          ? sampleCustomers(DateTime.now()).first.name
          : transactionCounterparty(movement),
      incomeCategory: incomeCategoryFromLabel(category),
      expenseCategory: expenseCategoryFromLabel(
        category ?? transactionCounterparty(movement),
      ),
      exchangeRateSyp: transactionRateSyp(movement),
      date: movement.occurredAt,
      description: transactionTitle(movement),
    );
  }

  final int? id;
  final String? voicePath;
  final int? exchangeRateSyp;
  final MovementType type;
  final String amountText;
  final MovementCurrency currency;
  final PaymentMethod paymentMethod;
  final String customerName;
  final IncomeCategory incomeCategory;
  final ExpenseCategory expenseCategory;
  final DateTime date;
  final String description;
}

/// Called when the manual form saves a movement and its session voice path.
typedef MovementSaved = void Function(
  TransactionModel movement,
  String? voicePath,
);

/// Opens the manual details form. [onSaved] receives the edited movement.
void showManualMovementSheet(
  BuildContext context, {
  required ManualMovementDraft draft,
  required MovementSaved onSaved,
}) {
  AppBottomSheet.show(
    context,
    title: AppStrings.movementEditManually,
    subtitle: '',
    child: ManualMovementSheet(draft: draft, onSaved: onSaved),
  );
}

class ManualMovementSheet extends StatefulWidget {
  const ManualMovementSheet({
    required this.draft,
    required this.onSaved,
    super.key,
  });

  final ManualMovementDraft draft;
  final MovementSaved onSaved;

  @override
  State<ManualMovementSheet> createState() => _ManualMovementSheetState();
}

class _ManualMovementSheetState extends State<ManualMovementSheet> {
  late final TextEditingController _amountController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _dateController;
  late MovementType _type;
  late MovementCurrency _currency;
  late PaymentMethod _paymentMethod;
  late String _customerName;
  late IncomeCategory _incomeCategory;
  late ExpenseCategory _expenseCategory;
  late DateTime _date;
  String? _voicePath;
  String? _amountError;

  @override
  void initState() {
    super.initState();
    final draft = widget.draft;
    _type = draft.type;
    _currency = draft.currency;
    _paymentMethod = draft.paymentMethod;
    _customerName = draft.customerName;
    _incomeCategory = draft.incomeCategory;
    _expenseCategory = draft.expenseCategory;
    _date = _clampToToday(draft.date);
    _voicePath = draft.voicePath;
    _amountController = TextEditingController(text: draft.amountText);
    _descriptionController = TextEditingController(text: draft.description);
    _dateController = TextEditingController(text: _dateLabel(_date));
  }

  List<String> get _customers {
    final names =
        sampleCustomers(DateTime.now()).map((customer) => customer.name);
    if (_customerName.isEmpty || names.contains(_customerName)) {
      return names.toList();
    }
    return [_customerName, ...names];
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_date.year, _date.month, _date.day),
      firstDate: DateTime(today.year - 2),
      lastDate: today,
    );
    if (picked == null) return;
    setState(() {
      _date = DateTime(
        picked.year,
        picked.month,
        picked.day,
        widget.draft.date.hour,
        widget.draft.date.minute,
      );
      _dateController.text = _dateLabel(_date);
    });
  }

  void _save() {
    final cents = centsFromAmount(_amountController.text);
    if (cents == null) {
      setState(() => _amountError = AppStrings.movementAmountInvalid);
      return;
    }

    final description = _descriptionController.text.trim();
    widget.onSaved(
      transactionFromEntry(
        id: widget.draft.id ?? DateTime.now().microsecondsSinceEpoch,
        type: _type,
        enteredHundredths: cents,
        currency: _currency,
        paymentMethod: _paymentMethod,
        customerName: _counterparty(),
        categoryLabel: _category(),
        occurredAt: _date,
        description: description,
        exchangeRateSyp: widget.draft.exchangeRateSyp,
      ),
      _voicePath,
    );
    Navigator.of(context).pop();
  }

  String _counterparty() {
    if (_type == MovementType.expense) return '';
    return _customerName;
  }

  String? _category() => switch (_type) {
        MovementType.income => incomeCategoryLabel(_incomeCategory),
        MovementType.expense => expenseCategoryLabel(_expenseCategory),
        MovementType.customerPayment => null,
      };

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;
    final showCustomer = _type != MovementType.expense;
    final showPayment = _type != MovementType.expense;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: available),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.movementTypeLabel,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            MovementTypeSelector(
              type: _type,
              filled: false,
              onChanged: (type) => setState(() => _type = type),
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.movementAmountAndCurrency,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              textDirection: TextDirection.ltr,
              style: UI.typography.bodyMedium,
              onChanged: (_) {
                if (_amountError != null) setState(() => _amountError = null);
              },
              decoration: appInputDecoration(errorText: _amountError),
            ),
            const SizedBox(height: 8),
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
            if (showPayment) ...[
              const SizedBox(height: 16),
              Text(
                AppStrings.movementPaymentMethodLabel,
                style:
                    UI.typography.labelMedium.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: MovementChoice(
                      label: AppStrings.movementPayCredit,
                      selected: _paymentMethod == PaymentMethod.credit,
                      expanded: true,
                      onTap: () => setState(
                        () => _paymentMethod = PaymentMethod.credit,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: MovementChoice(
                      label: AppStrings.movementPayCash,
                      selected: _paymentMethod == PaymentMethod.cash,
                      expanded: true,
                      onTap: () =>
                          setState(() => _paymentMethod = PaymentMethod.cash),
                    ),
                  ),
                ],
              ),
            ],
            if (showCustomer) ...[
              const SizedBox(height: 16),
              AppDropdown<String>(
                label: AppStrings.movementCustomerLabel,
                items: _customers,
                value:
                    _customers.contains(_customerName) ? _customerName : null,
                itemLabel: (name) => name,
                onChanged: (name) {
                  if (name == null) return;
                  setState(() => _customerName = name);
                },
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.movementCustomerHint,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ],
            const SizedBox(height: 16),
            if (_type == MovementType.expense)
              AppDropdown<ExpenseCategory>(
                label: AppStrings.movementCategoryLabel,
                items: ExpenseCategory.values,
                value: _expenseCategory,
                itemLabel: expenseCategoryLabel,
                onChanged: (category) {
                  if (category == null) return;
                  setState(() => _expenseCategory = category);
                },
              )
            else
              AppDropdown<IncomeCategory>(
                label: AppStrings.movementCategoryLabel,
                items: IncomeCategory.values,
                value: _incomeCategory,
                itemLabel: incomeCategoryLabel,
                onChanged: (category) {
                  if (category == null) return;
                  setState(() => _incomeCategory = category);
                },
              ),
            const SizedBox(height: 16),
            Text(
              AppStrings.movementDateLabel,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _dateController,
              readOnly: true,
              onTap: _pickDate,
              style: UI.typography.bodyMedium,
              decoration: appInputDecoration(
                prefixIcon: const Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.muted,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppStrings.movementDateFutureNote,
              style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 16),
            Text(
              AppStrings.movementDescriptionLabel,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descriptionController,
              minLines: 2,
              maxLines: 4,
              style: UI.typography.bodyMedium,
              decoration: appInputDecoration(),
            ),
            const SizedBox(height: 16),
            EditVoiceNote(
              voicePath: _voicePath,
              onChanged: (path) => setState(() => _voicePath = path),
            ),
            const SizedBox(height: 24),
            UIButton.primary(
              label: AppStrings.movementSave,
              expanded: true,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    super.dispose();
  }
}

DateTime _clampToToday(DateTime date) {
  final now = DateTime.now();
  if (date.isAfter(now)) return now;
  return date;
}

String _dateLabel(DateTime date) => formatMovementDate(date, DateTime.now());

String _amountText(int cents) {
  final whole = cents ~/ 100;
  final fraction = (cents % 100).toString().padLeft(2, '0');
  return '$whole.$fraction';
}

ExpenseCategory expenseCategoryFromLabel(String label) {
  for (final category in ExpenseCategory.values) {
    if (expenseCategoryLabel(category) == label) return category;
  }
  return ExpenseCategory.other;
}
