import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/presentation/widgets/dashboard/movement_card.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

/// Swipe toward the end to edit, and toward the start to delete.
class MovementDismissible extends StatelessWidget {
  const MovementDismissible({
    required this.movement,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
    this.voicePath,
    super.key,
  });

  final TransactionModel movement;
  final String? voicePath;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    if (movement.invoice != null) {
      return MovementCard(
        movement: movement,
        voicePath: voicePath,
        onTap: onTap,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radius),
      child: Dismissible(
        key: ValueKey(movement.id),
        direction: DismissDirection.horizontal,
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            onEdit();
            return false;
          }
          return true;
        },
        onDismissed: (_) => onDelete(),
        background: const _SwipeBackground(
          alignment: AlignmentDirectional.centerStart,
          color: AppColors.primaryTint,
          foreground: AppColors.primary,
          icon: Icons.edit_outlined,
          label: AppStrings.movementEdit,
          iconFirst: true,
        ),
        secondaryBackground: const _SwipeBackground(
          alignment: AlignmentDirectional.centerEnd,
          color: AppColors.accentTint,
          foreground: AppColors.accent,
          icon: Icons.delete_outline,
          label: AppStrings.movementDelete,
          iconFirst: false,
        ),
        child: MovementCard(
          movement: movement,
          voicePath: voicePath,
          onTap: onTap,
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.foreground,
    required this.icon,
    required this.label,
    required this.iconFirst,
  });

  final AlignmentGeometry alignment;
  final Color color;
  final Color foreground;
  final IconData icon;
  final String label;
  final bool iconFirst;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (iconFirst) ...[
                Icon(icon, color: foreground, size: UI.sizes.iconSm),
                const SizedBox(width: 8),
              ],
              Text(
                label,
                style: UI.typography.labelLarge.copyWith(color: foreground),
              ),
              if (!iconFirst) ...[
                const SizedBox(width: 8),
                Icon(icon, color: foreground, size: UI.sizes.iconSm),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
