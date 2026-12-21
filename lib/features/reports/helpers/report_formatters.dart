import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/reports/domain/entities/report_bucket.dart';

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

/// True when [anchor] falls in the week or month of [now].
bool isCurrentReportPeriod(
  ReportPeriod period,
  DateTime anchor,
  DateTime now,
) {
  if (period == ReportPeriod.monthly) {
    return anchor.year == now.year && anchor.month == now.month;
  }
  final start = startOfReportWeek(anchor);
  final today = DateTime(now.year, now.month, now.day);
  final end = start.add(const Duration(days: 6));
  return !today.isBefore(start) && !today.isAfter(end);
}
