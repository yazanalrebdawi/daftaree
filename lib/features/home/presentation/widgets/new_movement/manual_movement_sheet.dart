import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/loading_button_bloc_builder.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_bloc.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_list/customers_list_state.dart';
import 'package:daftare/features/home/helpers/customer_lookup.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_amount.dart';
import 'package:daftare/features/home/helpers/movement_categories.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/movement_write.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/home/home_enums.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_bloc.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_event.dart';
import 'package:daftare/features/home/presentation/bloc/movements/movements_state.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/edit_voice_note.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_type_selector.dart';
import 'package:daftare/features/transactions/data/models/category_model.dart';

/// Values shown in the manual details form.
class ManualMovementDraft {
  const ManualMovementDraft({
    required this.type,
    required this.amountText,
    required this.currency,
    required this.paymentMethod,
    required this.customerName,
    required this.categoryKey,
    required this.date,
    required this.description,
    this.id,
    this.customerId,
    this.voicePath,
    this.exchangeRateSyp,
  });

  factory ManualMovementDraft.fromMovement(
    TransactionModel movement, {
    String? voicePath,
  }) {
    final type = movementTypeFromCode(movement.type);
    final isExpense = type == MovementType.expense;
    return ManualMovementDraft(
      id: movement.id,
      voicePath: voicePath,
      type: type,
      amountText: movement.amount.toString(),
      currency: movementCurrencyFromCode(movement.currency),
      paymentMethod: paymentMethodFromCode(movement.paymentMethod),
      customerId: isExpense ? null : movement.customer?.id,
      customerName: isExpense ? '' : (movement.customer?.name ?? ''),
      categoryKey: movement.category ?? defaultCategoryKey(type),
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
  final int? customerId;
  final String customerName;
  final String categoryKey;
  final DateTime date;
  final String description;
}

/// Opens the manual details form. Saving updates the movement on the server.
void showManualMovementSheet(
  BuildContext context, {
  required ManualMovementDraft draft,
}) {
  context.read<CustomersListBloc>().add(const CustomersRequested());
  context.read<MovementsBloc>().add(const MovementCategoriesRequested());
  AppBottomSheet.show(
    context,
    title: AppStrings.movementEditManually,
    subtitle: '',
    child: MultiBlocProvider(
      providers: [
        BlocProvider.value(value: context.read<MovementsBloc>()),
        BlocProvider.value(value: context.read<CustomersListBloc>()),
      ],
      child: ManualMovementSheet(draft: draft),
    ),
  );
}

class ManualMovementSheet extends StatefulWidget {
  const ManualMovementSheet({
    required this.draft,
    super.key,
  });

  final ManualMovementDraft draft;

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
  int? _customerId;
  late String _customerName;
  late String _categoryKey;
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
    _customerId = draft.customerId;
    _customerName = draft.customerName;
    _categoryKey = draft.categoryKey;
    _date = _clampToToday(draft.date);
    _voicePath = draft.voicePath;
    _amountController = TextEditingController(text: draft.amountText);
    _descriptionController = TextEditingController(text: draft.description);
    _dateController = TextEditingController(text: _dateLabel(_date));
  }

  List<String> _customerNames(List<CustomerModel> customers) {
    final names = customerNames(customers);
    if (_customerName.isEmpty || names.contains(_customerName)) {
      return names;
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

  void _save(List<CustomerModel> customers) {
    final amount = apiAmountFromInput(_amountController.text);
    if (amount == null) {
      setState(() => _amountError = AppStrings.movementAmountInvalid);
      return;
    }

    final customerId = _type == MovementType.expense
        ? null
        : (_customerId ?? customerIdByName(customers, _customerName));
    final needsCustomer = _type == MovementType.customerPayment ||
        (_type == MovementType.income &&
            _paymentMethod == PaymentMethod.credit);
    if (needsCustomer && customerId == null) {
      ToastificationUtil.error(AppStrings.movementCustomerRequired);
      return;
    }

    final description = _descriptionController.text.trim();
    final params = movementWriteParams(
      type: _type,
      amount: amount,
      currency: _currency,
      paymentMethod: _paymentMethod,
      customerId: customerId,
      category:
          _type == MovementType.customerPayment ? null : _categoryKey,
      occurredAt: _date,
      description: description,
    );
    final id = widget.draft.id;
    final bloc = context.read<MovementsBloc>();
    if (id == null) {
      bloc.add(MovementCreateRequested(params, voicePath: _voicePath));
    } else {
      bloc.add(
        MovementUpdateRequested(
          id: id,
          params: params,
          voicePath: _voicePath,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;
    final showCustomer = _type != MovementType.expense;
    final showPayment = _type != MovementType.expense;

    return BlocListener<MovementsBloc, MovementsState>(
      listenWhen: (previous, current) {
        final saved = (current.success == MovementsSuccess.created ||
                current.success == MovementsSuccess.updated) &&
            previous.success != current.success;
        final failed = current.errorMessage != null &&
            current.errorMessage != previous.errorMessage;
        return saved || failed;
      },
      listener: (context, state) {
        if (state.success == MovementsSuccess.created ||
            state.success == MovementsSuccess.updated) {
          Navigator.of(context).pop();
          return;
        }
        final message = state.errorMessage;
        if (message == null || message.isEmpty) return;
        ToastificationUtil.error(message);
      },
      child: BlocBuilder<CustomersListBloc, CustomersListState>(
        buildWhen: (previous, current) =>
            previous.customers != current.customers,
        builder: (context, customersState) {
          final customers = _customerNames(customersState.customers);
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
              onChanged: (type) => setState(() {
                _type = type;
                _categoryKey = defaultCategoryKey(type);
                if (type == MovementType.expense) {
                  _customerId = null;
                  _customerName = '';
                }
              }),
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
            // Dual currency off: the movement keeps its own currency.
            if (context.money.dualEnabled) const SizedBox(height: 8),
            if (context.money.dualEnabled)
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
                items: customers,
                value:
                    customers.contains(_customerName) ? _customerName : null,
                itemLabel: (name) => name,
                onChanged: (name) {
                  if (name == null) return;
                  setState(() {
                    _customerName = name;
                    _customerId = customerIdByName(
                      customersState.customers,
                      name,
                    );
                  });
                },
              ),
              const SizedBox(height: 4),
              Text(
                AppStrings.movementCustomerHint,
                style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
              ),
            ],
            if (_type != MovementType.customerPayment) ...[
              const SizedBox(height: 16),
              BlocBuilder<MovementsBloc, MovementsState>(
                buildWhen: (previous, current) =>
                    previous.categories != current.categories,
                builder: (context, movementsState) {
                  final categories = movementCategoriesForType(
                    movementsState.categories,
                    _type,
                  );
                  final keys = [
                    for (final category in categories) category.key,
                  ];
                  return AppDropdown<String>(
                    label: AppStrings.movementCategoryLabel,
                    items: keys,
                    value: keys.contains(_categoryKey) ? _categoryKey : null,
                    itemLabel: (key) => _categoryLabel(categories, key),
                    onChanged: (key) {
                      if (key == null) return;
                      setState(() => _categoryKey = key);
                    },
                  );
                },
              ),
            ],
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
            LoadingButtonBlocBuilder<MovementsBloc, MovementsState>(
              isLoadingFromState: (state) => state.isSaving,
              label: AppStrings.movementSave,
              onPressed: () => _save(customersState.customers),
            ),
          ],
        ),
      ),
          );
        },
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

String _categoryLabel(List<CategoryModel> categories, String key) {
  for (final category in categories) {
    if (category.key == key) return category.label;
  }
  return key;
}
