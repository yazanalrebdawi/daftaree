import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/currency/display_currency.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/reports/data/models/expense_category_total_model.dart';

class ExpenseCategorySection extends StatelessWidget {
  const ExpenseCategorySection({required this.categories, super.key});

  final List<ExpenseCategoryTotalModel> categories;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    final maxCents = categories.fold<int>(
      0,
      (max, category) {
        final cents = usdCentsFromDecimal(category.amountUsd);
        return cents > max ? cents : max;
      },
    );

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.expensesByCategory,
            style: UI.typography.titleMedium,
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < categories.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            _CategoryBar(
              category: categories[i],
              widthFactor: maxCents == 0
                  ? 0
                  : usdCentsFromDecimal(categories[i].amountUsd) / maxCents,
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({required this.category, required this.widthFactor});

  final ExpenseCategoryTotalModel category;
  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(category.label, style: UI.typography.bodyMedium),
            Text(
              context.money.formatAmount(category.amountUsd),
              textDirection: TextDirection.ltr,
              style: UI.typography
                  .amount(const TextStyle(fontSize: 13))
                  .copyWith(color: AppColors.accent),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth * widthFactor.clamp(0, 1);
            return Align(
              alignment: AlignmentDirectional.centerStart,
              child: Container(
                width: width,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
