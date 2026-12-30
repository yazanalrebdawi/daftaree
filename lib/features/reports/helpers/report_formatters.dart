import 'package:decimal/decimal.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';

/// Saturday that starts the week containing [date].
DateTime startOfReportWeek(DateTime date) {
  final day = DateTime(date.year, date.month, date.day);
  final sinceSaturday = (day.weekday + 1) % 7;
  return day.subtract(Duration(days: sinceSaturday));
}

/// "تشرين الثاني 2026", or "22 – 28 تشرين الثاني" for a week.
String reportRangeLabel(ReportPeriod period, DateTime anchor) {
  if (period == ReportPeriod.monthly) {
    return '${AppStrings.months[anchor.month - 1]} ${anchor.year}';
  }

  final start = startOfReportWeek(anchor);
  final end = start.add(const Duration(days: 6));
  final startMonth = AppStrings.months[start.month - 1];
  final endMonth = AppStrings.months[end.month - 1];
  if (start.year == end.year && start.month == end.month) {
    return '${start.day} – ${end.day} $endMonth';
  }
  if (start.year == end.year) {
    return '${start.day} $startMonth – ${end.day} $endMonth';
  }
  return '${start.day} $startMonth ${start.year} – '
      '${end.day} $endMonth ${end.year}';
}

/// `Y-m-d` for `GET /reports/summary?date=`.
String reportDateQuery(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

DateTime reportDateOnly(DateTime date) =>
    DateTime(date.year, date.month, date.day);

/// True when every chart bar is zero income and zero expense.
bool reportChartIsEmpty(List<ReportChartPointModel> chart) => chart.every(
      (point) =>
          point.incomeUsd == Decimal.zero && point.expenseUsd == Decimal.zero,
    );
