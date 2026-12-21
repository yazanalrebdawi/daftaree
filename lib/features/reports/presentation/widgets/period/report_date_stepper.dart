import 'package:flutter/material.dart';
import 'package:daftare/core/theme/ui.dart';

/// Moves the report to the previous or next week or month.
class ReportDateStepper extends StatelessWidget {
  const ReportDateStepper({
    required this.label,
    required this.onPrevious,
    required this.onNext,
    required this.onPick,
    super.key,
  });

  final String label;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StepButton(icon: Icons.chevron_right, onTap: onPrevious),
        Expanded(
          child: GestureDetector(
            onTap: onPick,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: UI.typography.titleMedium,
              ),
            ),
          ),
        ),
        _StepButton(icon: Icons.chevron_left, onTap: onNext),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 40,
        height: 40,
        child: Icon(icon, color: AppColors.ink, size: UI.sizes.iconMd),
      ),
    );
  }
}
