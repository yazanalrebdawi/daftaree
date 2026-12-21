import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/movement_choice.dart';

/// The three ways a movement can be recorded.
class MovementTypeSelector extends StatelessWidget {
  const MovementTypeSelector({
    required this.type,
    required this.onChanged,
    this.filled = true,
    super.key,
  });

  final MovementType type;
  final ValueChanged<MovementType> onChanged;

  /// Solid green when selected. Light green when false.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        MovementChoice(
          label: AppStrings.movementTypeIncome,
          selected: type == MovementType.income,
          filled: filled,
          onTap: () => onChanged(MovementType.income),
        ),
        MovementChoice(
          label: AppStrings.movementTypeExpense,
          selected: type == MovementType.expense,
          filled: filled,
          onTap: () => onChanged(MovementType.expense),
        ),
        MovementChoice(
          label: AppStrings.movementTypeCustomerPayment,
          selected: type == MovementType.customerPayment,
          filled: filled,
          onTap: () => onChanged(MovementType.customerPayment),
        ),
      ],
    );
  }
}
