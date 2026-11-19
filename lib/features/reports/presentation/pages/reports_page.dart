import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/features/reports/data/datasources/sample_report_data.dart';
import 'package:daftare/features/reports/domain/entities/report_bucket.dart';
import 'package:daftare/features/reports/helpers/report_formatters.dart';
import 'package:daftare/features/reports/presentation/widgets/debts_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/income_expense_chart.dart';
import 'package:daftare/features/reports/presentation/widgets/profit_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/report_period_toggle.dart';
import 'package:daftare/features/reports/presentation/widgets/report_totals_row.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({required this.totalDebtsCents, super.key});

  final int totalDebtsCents;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  ReportPeriod _period = ReportPeriod.monthly;

  @override
  Widget build(BuildContext context) {
    final isMonthly = _period == ReportPeriod.monthly;
    final buckets = sampleReportBuckets(_period);
    final incomeCents = buckets.incomeCents;
    final expenseCents = buckets.expenseCents;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          const AppPageHeader(title: AppStrings.reportsTitle),
          const SizedBox(height: 16),
          ReportPeriodToggle(
            period: _period,
            onChanged: (period) => setState(() => _period = period),
          ),
          const SizedBox(height: 16),
          ProfitSummaryCard(
            title: isMonthly
                ? AppStrings.profitThisMonth
                : AppStrings.profitThisWeek,
            periodLabel: isMonthly
                ? monthYearLabel(DateTime.now())
                : AppStrings.periodThisWeek,
            profitCents: incomeCents - expenseCents,
          ),
          const SizedBox(height: 16),
          IncomeExpenseChart(buckets: buckets),
          const SizedBox(height: 16),
          ReportTotalsRow(
            incomeCents: incomeCents,
            expenseCents: expenseCents,
          ),
          const SizedBox(height: 16),
          DebtsSummaryCard(totalDebtsCents: widget.totalDebtsCents),
        ],
      ),
    );
  }
}
