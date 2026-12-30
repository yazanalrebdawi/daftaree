import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/helpers/usd_formatter.dart';
import 'package:daftare/core/widgets/app_page_header.dart';
import 'package:daftare/core/widgets/toast_notification.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';
import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/helpers/report_formatters.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_event.dart';
import 'package:daftare/features/reports/presentation/bloc/reports_state.dart';
import 'package:daftare/features/reports/presentation/widgets/chart/income_expense_chart.dart';
import 'package:daftare/features/reports/presentation/widgets/period/report_date_stepper.dart';
import 'package:daftare/features/reports/presentation/widgets/period/report_period_toggle.dart';
import 'package:daftare/features/reports/presentation/widgets/shared/reports_load_error.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/debts_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/expense_category_section.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/profit_summary_card.dart';
import 'package:daftare/features/reports/presentation/widgets/summary/report_totals_row.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({
    required this.owingCount,
    super.key,
  });

  final int owingCount;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  String? _shownError;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReportsBloc, ReportsState>(
      listenWhen: (previous, current) {
        return current.errorMessage != null &&
            current.errorMessage != previous.errorMessage &&
            current.hasLoaded;
      },
      listener: (context, state) {
        final message = state.errorMessage;
        if (message != null &&
            message.isNotEmpty &&
            message != _shownError) {
          _shownError = message;
          ToastificationUtil.error(message);
        }
        if (message == null) _shownError = null;
      },
      builder: (context, state) {
        return ReportsContent(
          state: state,
          owingCount: widget.owingCount,
          onPeriodChanged: (period) => context
              .read<ReportsBloc>()
              .add(ReportsPeriodChanged(period)),
          onPrevious: () => context
              .read<ReportsBloc>()
              .add(const ReportsDateShifted(-1)),
          onNext: () =>
              context.read<ReportsBloc>().add(const ReportsDateShifted(1)),
          onPickDate: () => _pickDate(context, state.anchor),
          onRetry: () => context
              .read<ReportsBloc>()
              .add(const ReportsRetryRequested()),
        );
      },
    );
  }

  Future<void> _pickDate(BuildContext context, DateTime anchor) async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 5);
    final lastDate = DateTime(now.year + 2, 12, 31);
    var initial = reportDateOnly(anchor);
    if (initial.isBefore(firstDate)) initial = firstDate;
    if (initial.isAfter(lastDate)) initial = lastDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null || !context.mounted) return;
    context.read<ReportsBloc>().add(ReportsDateChanged(picked));
  }
}

class ReportsContent extends StatelessWidget {
  const ReportsContent({
    required this.state,
    required this.owingCount,
    required this.onPeriodChanged,
    required this.onPrevious,
    required this.onNext,
    required this.onPickDate,
    required this.onRetry,
    super.key,
  });

  final ReportsState state;
  final int owingCount;
  final ValueChanged<ReportPeriod> onPeriodChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPickDate;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final summary = state.summary;
    final rangeLabel = reportRangeLabel(state.period, state.anchor);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.pageGutter),
        children: [
          const AppPageHeader(title: AppStrings.reportsTitle),
          const SizedBox(height: 16),
          ReportPeriodToggle(
            period: state.period,
            onChanged: onPeriodChanged,
          ),
          const SizedBox(height: 8),
          ReportDateStepper(
            label: rangeLabel,
            onPrevious: onPrevious,
            onNext: onNext,
            onPick: onPickDate,
          ),
          const SizedBox(height: 16),
          if (state.isLoading && !state.hasLoaded)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (!state.hasLoaded && state.errorMessage != null)
            ReportsLoadError(
              message: state.errorMessage!,
              onRetry: onRetry,
            )
          else if (summary != null)
            ReportsSummaryBody(
              summary: summary,
              period: state.period,
              rangeLabel: rangeLabel,
              owingCount: owingCount,
            ),
        ],
      ),
    );
  }
}

class ReportsSummaryBody extends StatelessWidget {
  const ReportsSummaryBody({
    required this.summary,
    required this.period,
    required this.rangeLabel,
    required this.owingCount,
    super.key,
  });

  final ReportSummaryModel summary;
  final ReportPeriod period;
  final String rangeLabel;
  final int owingCount;

  @override
  Widget build(BuildContext context) {
    final isMonthly = period == ReportPeriod.monthly;
    final buckets = reportChartIsEmpty(summary.chart)
        ? const <ReportChartPointModel>[]
        : summary.chart;

    return Column(
      children: [
        ProfitSummaryCard(
          title: isMonthly
              ? AppStrings.profitThisMonth
              : AppStrings.profitThisWeek,
          periodLabel: rangeLabel,
          profitCents: usdCentsFromDecimal(summary.netProfitUsd),
        ),
        const SizedBox(height: 16),
        IncomeExpenseChart(buckets: buckets),
        const SizedBox(height: 16),
        ReportTotalsRow(
          incomeCents: usdCentsFromDecimal(summary.incomeUsd),
          expenseCents: usdCentsFromDecimal(summary.expenseUsd),
        ),
        if (summary.expensesByCategory.isNotEmpty) ...[
          const SizedBox(height: 16),
          ExpenseCategorySection(categories: summary.expensesByCategory),
        ],
        const SizedBox(height: 16),
        DebtsSummaryCard(
          totalDebtsCents: usdCentsFromDecimal(summary.totalReceivablesUsd),
          owingCount: owingCount,
        ),
      ],
    );
  }
}
