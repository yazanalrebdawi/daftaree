import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/theme/ui.dart';

class SettingsActionRow extends StatelessWidget {
  const SettingsActionRow({
    required this.label,
    required this.icon,
    required this.onTap,
    this.trailing,
    this.foreground = AppColors.ink,
    super.key,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final String? trailing;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.pageGutter,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(AppSizes.radius),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: foreground),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: UI.typography.titleSmall.copyWith(color: foreground),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 8),
              Text(
                trailing!,
                textDirection: TextDirection.ltr,
                style: UI.typography.amount(const TextStyle(fontSize: 12))
                    .copyWith(color: AppColors.muted),
              ),
              const SizedBox(width: 4),
            ],
            Icon(Icons.chevron_left, size: 20, color: foreground),
          ],
        ),
      ),
    );
  }
}
