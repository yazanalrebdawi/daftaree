import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/datasources/sample_customer_data.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_note_field.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_preview.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/new_movement_choices.dart';

/// Opens the new-movement sheet. [onSaved] receives the movement to show on home.
void showNewMovementSheet(
  BuildContext context, {
  required int exchangeRateSyp,
  required ValueChanged<Movement> onSaved,
}) {
  AppBottomSheet.show(
    context,
    title: AppStrings.newMovementTitle,
    subtitle: AppStrings.newMovementSubtitle,
    child: NewMovementSheet(
      exchangeRateSyp: exchangeRateSyp,
      onSaved: onSaved,
    ),
  );
}

/// Note, voice, type, and preview. Saving builds one in-memory movement.
class NewMovementSheet extends StatefulWidget {
  const NewMovementSheet({
    required this.exchangeRateSyp,
    required this.onSaved,
    super.key,
  });

  final int exchangeRateSyp;
  final ValueChanged<Movement> onSaved;

  @override
  State<NewMovementSheet> createState() => _NewMovementSheetState();
}

class _NewMovementSheetState extends State<NewMovementSheet> {
  final _noteController = TextEditingController();
  final _amountController = TextEditingController();
  late final List<String> _customers;
  late String _customerName;
  var _type = MovementType.income;
  var _currency = MovementCurrency.usd;
  var _paymentMethod = PaymentMethod.cash;
  var _incomeCategory = IncomeCategory.sales;
  var _expenseCategory = ExpenseCategory.rent;
  DateTime _date = DateTime.now();
  String? _voicePath;
  String? _amountError;

  @override
  void initState() {
    super.initState();
    _customers = sampleCustomers(DateTime.now())
        .map((customer) => customer.name)
        .toList();
    _customerName = _customers.first;
    _amountController.addListener(_onAmountChanged);
  }

  void _onAmountChanged() {
    setState(() => _amountError = null);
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
        now.hour,
        now.minute,
      );
    });
  }

  void _save() {
    final cents = centsFromAmount(_amountController.text);
    if (cents == null) {
      setState(() => _amountError = AppStrings.movementAmountInvalid);
      return;
    }

    final note = _noteController.text.trim();
    final rate = widget.exchangeRateSyp;
    widget.onSaved(
      Movement(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: note,
        counterparty: _counterparty(),
        type: _type,
        paymentMethod:
            _type == MovementType.income ? _paymentMethod : PaymentMethod.cash,
        amountCents: usdCentsFromEntry(
          enteredHundredths: cents,
          currency: _currency,
          sypPerUsd: rate,
        ),
        originalAmountHundredths: cents,
        currency: _currency,
        exchangeRateSyp: rate,
        category: _category(),
        occurredAt: _date,
        voicePath: _voicePath,
      ),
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

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: available),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MovementNoteField(
              controller: _noteController,
              onVoicePath: (path) => setState(() => _voicePath = path),
            ),
            const SizedBox(height: 16),
            MovementPreview(
              type: _type,
              onTypeChanged: (type) => setState(() => _type = type),
              amountController: _amountController,
              amountError: _amountError,
              currency: _currency,
              onCurrencyChanged: (currency) =>
                  setState(() => _currency = currency),
              paymentMethod: _paymentMethod,
              onPaymentMethodChanged: (method) =>
                  setState(() => _paymentMethod = method),
              incomeCategory: _incomeCategory,
              onIncomeCategoryChanged: (category) =>
                  setState(() => _incomeCategory = category),
              expenseCategory: _expenseCategory,
              onExpenseCategoryChanged: (category) =>
                  setState(() => _expenseCategory = category),
              customerName: _customerName,
              customers: _customers,
              onCustomerChanged: (name) => setState(() => _customerName = name),
              date: _date,
              onPickDate: _pickDate,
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
    _amountController.removeListener(_onAmountChanged);
    _noteController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}
