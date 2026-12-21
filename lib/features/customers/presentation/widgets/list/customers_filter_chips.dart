import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';

enum CustomerListFilter { all, owing }

class CustomersFilterChips extends StatelessWidget {
  const CustomersFilterChips({
    required this.filter,
    required this.allCount,
    required this.owingCount,
    required this.onChanged,
    super.key,
  });

  final CustomerListFilter filter;
  final int allCount;
  final int owingCount;
  final ValueChanged<CustomerListFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CustomerFilterChip(
          label: AppStrings.customersFilterAll,
          count: allCount,
          selected: filter == CustomerListFilter.all,
          onTap: () => onChanged(CustomerListFilter.all),
        ),
        const SizedBox(width: 8),
        _CustomerFilterChip(
          label: AppStrings.customersFilterOwing,
          count: owingCount,
          selected: filter == CustomerListFilter.owing,
          onTap: () => onChanged(CustomerListFilter.owing),
        ),
      ],
    );
  }
}

class _CustomerFilterChip extends StatelessWidget {
  const _CustomerFilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Text(
          '$label ($count)',
          style: UI.typography.labelLarge.copyWith(
            color: selected ? AppColors.surface : AppColors.ink,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
