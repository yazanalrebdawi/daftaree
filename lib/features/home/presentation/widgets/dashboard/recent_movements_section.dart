import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/home/presentation/widgets/movements/movement_dismissible.dart';

class RecentMovementsSection extends StatelessWidget {
  const RecentMovementsSection({
    required this.movements,
    required this.onMovementTap,
    required this.onEdit,
    required this.onDelete,
    required this.onShowAll,
    this.voicePathFor,
    super.key,
  });

  final List<TransactionModel> movements;
  final ValueChanged<TransactionModel> onMovementTap;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;
  final String? Function(int id)? voicePathFor;
  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.homeRecentMovements,
                style: UI.typography.titleMedium),
            GestureDetector(
              onTap: onShowAll,
              child: Text(
                AppStrings.homeShowAll,
                style:
                    UI.typography.labelMedium.copyWith(color: AppColors.muted),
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
