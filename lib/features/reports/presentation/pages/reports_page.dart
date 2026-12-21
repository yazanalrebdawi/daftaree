import 'package:flutter/material.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/features/reports/data/datasources/sample_report_data.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/features/reports/data/models/expense_category_total_model.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';
import 'package:decimal/decimal.dart';
import 'package:daftare/features/reports/helpers/report_formatters.dart';
import 'package:daftare/features/reports/presentation/widgets/chart/income_expense_chart.dart';
import 'package:daftare/features/reports/presentation/widgets/period/report_date_stepper.dart';
import 'package:daftare/features/reports/presentation/widgets/period/report_period_toggle.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/debts_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/expense_category_section.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/profit_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/report_totals_row.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({
    required this.totalDebtsCents,
    required this.owingCount,
    super.key,
  });

  final int totalDebtsCents;
  final int owingCount;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  ReportPeriod _period = ReportPeriod.monthly;
  DateTime _anchor = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final isMonthly = _period == ReportPeriod.monthly;
    final current = isCurrentReportPeriod(_period, _anchor, DateTime.now());
    final buckets =
        current ? sampleReportBuckets(_period) : const <ReportChartPointModel>[];
    final categories = current
        ? sampleExpenseCategories(_period)
        : const <ExpenseCategoryTotalModel>[];
    final incomeCents = usdCentsFromDecimal(
      buckets.fold<Decimal>(
        Decimal.zero,
        (sum, bucket) => sum + bucket.incomeUsd,
      ),
    );
    final expenseCents = usdCentsFromDecimal(
      buckets.fold<Decimal>(
        Decimal.zero,
        (sum, bucket) => sum + bucket.expenseUsd,
      ),
    );
    final rangeLabel = reportRangeLabel(_period, _anchor);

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
          const SizedBox(height: 8),
          ReportDateStepper(
            label: rangeLabel,
            onPrevious: () => _shift(-1),
            onNext: () => _shift(1),
            onPick: _pickDate,
          ),
          const SizedBox(height: 16),
          ProfitSummaryCard(
            title: isMonthly
                ? AppStrings.profitThisMonth
                : AppStrings.profitThisWeek,
            periodLabel: rangeLabel,
            profitCents: incomeCents - expenseCents,
          ),
          const SizedBox(height: 16),
          IncomeExpenseChart(buckets: buckets),
          const SizedBox(height: 16),
          ReportTotalsRow(
            incomeCents: incomeCents,
            expenseCents: expenseCents,
          ),
          if (categories.isNotEmpty) ...[
            const SizedBox(height: 16),
            ExpenseCategorySection(categories: categories),
          ],
          const SizedBox(height: 16),
          DebtsSummaryCard(
            totalDebtsCents: widget.totalDebtsCents,
            owingCount: widget.owingCount,
          ),
        ],
      ),
    );
  }

  void _shift(int direction) {
    setState(() {
      _anchor = _period == ReportPeriod.monthly
          ? DateTime(_anchor.year, _anchor.month + direction)
          : _anchor.add(Duration(days: 7 * direction));
    });
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 5);
    final lastDate = DateTime(now.year + 2, 12, 31);
    var initial = DateTime(_anchor.year, _anchor.month, _anchor.day);
    if (initial.isBefore(firstDate)) initial = firstDate;
    if (initial.isAfter(lastDate)) initial = lastDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _anchor = DateTime(picked.year, picked.month, picked.day);
    });
  }
}
