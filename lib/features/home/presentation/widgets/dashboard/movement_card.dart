import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/home/helpers/transaction_view.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/voice_note_button.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

class MovementCard extends StatelessWidget {
  const MovementCard({
    required this.movement,
    this.voicePath,
    this.onTap,
    super.key,
  });

  final TransactionModel movement;
  final String? voicePath;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isMoneyIn = transactionIsMoneyIn(movement);
    final sign = isMoneyIn ? '+' : AppStrings.minusSign;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSizes.radius),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movementTypeLabel(movementTypeFromCode(movement.type)),
                    style: UI.typography.titleMedium.copyWith(
                      color: isMoneyIn ? AppColors.primary : AppColors.accent,
                    ),
                  ),
                  if (transactionTitle(movement).isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      transactionTitle(movement),
                      style: UI.typography.bodyMedium,
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    '${formatMovementTime(movement.occurredAt)} · '
                    '${paymentMethodLabel(paymentMethodFromCode(movement.paymentMethod))}',
                    style: UI.typography.bodySmall
                        .copyWith(color: AppColors.muted),
                  ),
                  if (_detailLine(movement).isNotEmpty)
                    Text(
                      _detailLine(movement),
                      style: UI.typography.bodySmall
                          .copyWith(color: AppColors.muted),
                    ),
                ],
              ),
            ),
            if (voicePath != null) ...[
              const SizedBox(width: 12),
              VoiceNoteButton(
                path: voicePath!,
                recordIcon: true,
              ),
            ],
            const SizedBox(width: 12),
            Text(
              '$sign ${context.money.formatAmount(movement.amountUsd)}',
              textDirection: TextDirection.ltr,
              style:
                  UI.typography.amount(const TextStyle(fontSize: 18)).copyWith(
                        color: isMoneyIn ? AppColors.primary : AppColors.accent,
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

String _detailLine(TransactionModel movement) {
  if (movementTypeFromCode(movement.type) == MovementType.expense) {
    final category =
        movement.categoryLabel?.trim() ?? movement.category?.trim() ?? '';
    if (category.isNotEmpty) return category;
  }
  return transactionCounterparty(movement);
}
