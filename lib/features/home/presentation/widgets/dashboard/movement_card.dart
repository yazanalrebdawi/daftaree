import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/domain/entities/movement.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/voice_note_button.dart';

class MovementCard extends StatelessWidget {
  const MovementCard({
    required this.movement,
    this.onTap,
    super.key,
  });

  final Movement movement;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isMoneyIn = movement.type != MovementType.expense;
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
                    movementTypeLabel(movement.type),
                    style: UI.typography.titleMedium.copyWith(
                      color: isMoneyIn ? AppColors.primary : AppColors.accent,
                    ),
                  ),
                  if (movement.title.trim().isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      movement.title,
                      style: UI.typography.bodyMedium,
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    '${formatMovementTime(movement.occurredAt)} · '
                    '${paymentMethodLabel(movement.paymentMethod)}',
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
            if (movement.voicePath != null) ...[
              const SizedBox(width: 12),
              VoiceNoteButton(
                path: movement.voicePath!,
                recordIcon: true,
              ),
            ],
            const SizedBox(width: 12),
            Text(
              '$sign ${formatUsd(movement.amountCents)}',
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

String _detailLine(Movement movement) {
  if (movement.type == MovementType.expense) {
    final category = movement.category?.trim() ?? '';
    if (category.isNotEmpty) return category;
  }
  return movement.counterparty.trim();
}
