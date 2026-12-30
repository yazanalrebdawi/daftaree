import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/customers/helpers/statement_view.dart';
import 'package:daftare/features/home/helpers/home_formatters.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';

class CustomerStatementRow extends StatelessWidget {
  const CustomerStatementRow({required this.transaction, super.key});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final increasesDebt = customerStatementIncreasesDebt(transaction);
    final color = increasesDebt ? AppColors.accent : AppColors.primary;
    final equivalent = customerStatementUsdEquivalent(transaction);

    return Container(
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customerStatementTitle(transaction),
                  style: UI.typography.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  formatFilterDate(transaction.occurredAt.toLocal()),
                  style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                customerStatementAmount(transaction),
                textDirection: TextDirection.ltr,
                style: UI.typography
                    .amount(const TextStyle(fontSize: 16))
                    .copyWith(color: color),
              ),
              if (equivalent != null) ...[
                const SizedBox(height: 4),
                Text(
                  equivalent,
                  textDirection: TextDirection.ltr,
                  style: UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
