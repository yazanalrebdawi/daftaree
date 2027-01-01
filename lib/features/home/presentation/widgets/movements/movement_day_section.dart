import 'package:flutter/material.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_dismissible.dart';

class MovementDaySection extends StatelessWidget {
  const MovementDaySection({
    required this.day,
    required this.movements,
    required this.netCents,
    required this.onMovementTap,
    required this.onEdit,
    required this.onDelete,
    this.voicePathFor,
    super.key,
  });

  final DateTime day;
  final List<TransactionModel> movements;
  final int netCents;
  final ValueChanged<TransactionModel> onMovementTap;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;
  final String? Function(int id)? voicePathFor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              formatMovementDayHeading(day, DateTime.now()),
              style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
            ),
            Text(
              context.money.formatSigned(netCents),
              textDirection: TextDirection.ltr,
              style: UI.typography.labelLarge.copyWith(
                color: netCents < 0 ? AppColors.accent : AppColors.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final movement in movements) ...[
          MovementDismissible(
            movement: movement,
            voicePath: voicePathFor?.call(movement.id),
            onTap: () => onMovementTap(movement),
            onEdit: () => onEdit(movement),
            onDelete: () => onDelete(movement),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }
}
