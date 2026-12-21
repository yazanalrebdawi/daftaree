import 'package:flutter/material.dart';
import 'package:daftare/core/theme/ui.dart';

/// A pill the new-movement sheet uses for a single choice.
class MovementChoice extends StatelessWidget {
  const MovementChoice({
    required this.label,
    required this.selected,
    required this.onTap,
    this.filled = false,
    this.expanded = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Filled green when selected. Outlined when false.
  final bool filled;

  /// Stretches to the width of a [Row] cell.
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color foreground;
    final Color border;
    if (selected && filled) {
      background = AppColors.primary;
      foreground = AppColors.surface;
      border = AppColors.primary;
    } else if (selected) {
      background = AppColors.primaryTint;
      foreground = AppColors.primary;
      border = AppColors.primary;
    } else {
      background = AppColors.surface;
      foreground = AppColors.ink;
      border = AppColors.line;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: expanded ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: border),
        ),
        child: Text(
          label,
          style: UI.typography.body(const TextStyle(fontSize: 14)).copyWith(
                color: foreground,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
        ),
      ),
    );
  }
}
