import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

class DualCurrencySwitchTile extends StatefulWidget {
  const DualCurrencySwitchTile({
    super.key,
    required this.onChanged,
  });

  final VoidCallback onChanged;

  @override
  State<DualCurrencySwitchTile> createState() => _DualCurrencySwitchTileState();
}

class _DualCurrencySwitchTileState extends State<DualCurrencySwitchTile> {
  bool _enabled = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.pageGutter,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.dualCurrencyTitle,
                  style: UI.typography.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  AppStrings.dualCurrencySubtitle,
                  style:
                      UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Switch(
            value: _enabled,
            onChanged: (enabled) {
              setState(() => _enabled = enabled);
              widget.onChanged();
            },
            thumbColor: const WidgetStatePropertyAll(AppColors.surface),
            trackColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.primary;
              }
              return AppColors.muted;
            }),
            trackOutlineColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return AppColors.primary;
              }
              return AppColors.muted;
            }),
          ),
        ],
      ),
    );
  }
}
