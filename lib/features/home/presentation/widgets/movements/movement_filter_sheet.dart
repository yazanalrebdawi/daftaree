import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/app_bottom_sheet.dart';
import 'package:daftare/core/widgets/app_dropdown.dart';
import 'package:daftare/core/widgets/app_input.dart';
import 'package:daftare/core/widgets/ui_button.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/home/helpers/customer_lookup.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_list_filter.dart';

void showMovementFilterSheet(
  BuildContext context, {
  required MovementListFilter filter,
  required List<CustomerModel> customers,
  required ValueChanged<MovementListFilter> onApply,
}) {
  AppBottomSheet.show(
    context,
    title: AppStrings.movementFilter,
    subtitle: AppStrings.movementFilterSubtitle,
    child: MovementFilterForm(
      filter: filter,
      customers: customers,
      onApply: onApply,
    ),
  );
}

class MovementFilterForm extends StatefulWidget {
  const MovementFilterForm({
    required this.filter,
    required this.customers,
    required this.onApply,
    super.key,
  });

  final MovementListFilter filter;
  final List<CustomerModel> customers;
  final ValueChanged<MovementListFilter> onApply;

  @override
  State<MovementFilterForm> createState() => _MovementFilterFormState();
}

enum _TypeChoice { all, income, expense, customerPayment }

class _MovementFilterFormState extends State<MovementFilterForm> {
  late _TypeChoice _type;
  late String _customer;
  DateTime? _from;
  DateTime? _to;

  @override
  void initState() {
    super.initState();
    _type = _choiceOf(widget.filter.type);
    _customer = widget.filter.customer ?? AppStrings.movementFilterAll;
    _from = widget.filter.from;
    _to = widget.filter.to;
  }

  @override
  Widget build(BuildContext context) {
    final available = MediaQuery.sizeOf(context).height -
        MediaQuery.viewInsetsOf(context).bottom -
        180;
    final customerItems = [
      AppStrings.movementFilterAll,
      ...customerNames(widget.customers)
          .where((name) => name != AppStrings.movementFilterAll),
    ];
    final customerValue =
        customerItems.contains(_customer) ? _customer : AppStrings.movementFilterAll;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: available),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              AppStrings.movementFilterPeriod,
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _FilterDateField(
                    label: AppStrings.movementFilterFrom,
                    date: _from,
                    onPick: () => _pickDate(isFrom: true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _FilterDateField(
                    label: AppStrings.movementFilterTo,
                    date: _to,
                    onPick: () => _pickDate(isFrom: false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AppDropdown<_TypeChoice>(
              label: AppStrings.movementTypeLabel,
              value: _type,
              items: _TypeChoice.values,
              itemLabel: _choiceLabel,
              onChanged: (type) {
                if (type == null) return;
                setState(() => _type = type);
              },
            ),
            const SizedBox(height: 16),
            AppDropdown<String>(
              label: AppStrings.movementCustomerLabel,
              value: customerValue,
              items: customerItems,
              itemLabel: (name) => name,
              onChanged: (name) {
                if (name == null) return;
                setState(() => _customer = name);
              },
            ),
            const SizedBox(height: 24),
            UIButton.primary(
              label: AppStrings.movementFilterApply,
              expanded: true,
              onPressed: _apply,
            ),
            const SizedBox(height: 12),
            UIButton.outlined(
              label: AppStrings.movementFilterClear,
              expanded: true,
              onPressed: _clear,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final today = DateTime.now();
    final current = isFrom ? _from : _to;
    final picked = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime(today.year, today.month, today.day),
      firstDate: DateTime(today.year - 2),
      lastDate: today,
    );
    if (picked == null) return;
    setState(() {
      final day = DateTime(picked.year, picked.month, picked.day);
      if (isFrom) {
        _from = day;
      } else {
        _to = day;
      }
    });
  }

  void _apply() {
    var from = _from;
    var to = _to;
    if (from != null && to != null && from.isAfter(to)) {
      final swapped = from;
      from = to;
      to = swapped;
    }
    final selectedName =
        _customer == AppStrings.movementFilterAll ? null : _customer;
    widget.onApply(
      MovementListFilter(
        type: _movementType(_type),
        customer: selectedName,
        customerId: customerIdByName(widget.customers, selectedName ?? ''),
        from: from,
        to: to,
      ),
    );
    Navigator.of(context).pop();
  }

  void _clear() {
    widget.onApply(const MovementListFilter());
    Navigator.of(context).pop();
  }
}

_TypeChoice _choiceOf(MovementType? type) => switch (type) {
      null => _TypeChoice.all,
      MovementType.income => _TypeChoice.income,
      MovementType.expense => _TypeChoice.expense,
      MovementType.customerPayment => _TypeChoice.customerPayment,
    };

MovementType? _movementType(_TypeChoice choice) => switch (choice) {
      _TypeChoice.all => null,
      _TypeChoice.income => MovementType.income,
      _TypeChoice.expense => MovementType.expense,
      _TypeChoice.customerPayment => MovementType.customerPayment,
    };

String _choiceLabel(_TypeChoice choice) => switch (choice) {
      _TypeChoice.all => AppStrings.movementFilterAll,
      _TypeChoice.income => AppStrings.movementTypeIncome,
      _TypeChoice.expense => AppStrings.movementTypeExpense,
      _TypeChoice.customerPayment => AppStrings.movementTypeCustomerPayment,
    };

class _FilterDateField extends StatelessWidget {
  const _FilterDateField({
    required this.label,
    required this.date,
    required this.onPick,
  });

  final String label;
  final DateTime? date;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final value = date == null
        ? AppStrings.movementFilterAll
        : formatFilterDate(date!);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
            child: Text(value, style: UI.typography.bodyMedium),
          ),
        ),
      ],
    );
  }
}
