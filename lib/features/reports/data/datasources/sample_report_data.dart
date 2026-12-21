import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/reports/domain/entities/report_bucket.dart';

/// Placeholder report buckets until the API data source is added.
/// Monthly totals: income $2,400.00, expenses $950.00.
List<ReportBucket> sampleReportBuckets(ReportPeriod period) => switch (period) {
      ReportPeriod.monthly => _monthly,
      ReportPeriod.weekly => _weekly,
    };

const List<ReportBucket> _monthly = [
  ReportBucket(label: 'أسبوع 1', incomeCents: 45000, expenseCents: 20000),
  ReportBucket(label: 'أسبوع 2', incomeCents: 65000, expenseCents: 25000),
  ReportBucket(label: 'أسبوع 3', incomeCents: 50000, expenseCents: 15000),
  ReportBucket(label: 'أسبوع 4', incomeCents: 80000, expenseCents: 35000),
];

const List<ReportBucket> _weekly = [
  ReportBucket(label: 'سبت', incomeCents: 12000, expenseCents: 2000),
  ReportBucket(label: 'أحد', incomeCents: 4500, expenseCents: 0),
  ReportBucket(label: 'إثنين', incomeCents: 8000, expenseCents: 1500),
  ReportBucket(label: 'ثلاثاء', incomeCents: 0, expenseCents: 800),
  ReportBucket(label: 'أربعاء', incomeCents: 6500, expenseCents: 0),
  ReportBucket(label: 'خميس', incomeCents: 11000, expenseCents: 1200),
  ReportBucket(label: 'جمعة', incomeCents: 3000, expenseCents: 500),
];

/// Category bars under the chart. Amounts sum to that period's expenses.
List<ExpenseCategoryTotal> sampleExpenseCategories(ReportPeriod period) =>
    switch (period) {
      ReportPeriod.monthly => _monthlyCategories,
      ReportPeriod.weekly => _weeklyCategories,
    };

const List<ExpenseCategoryTotal> _monthlyCategories = [
  ExpenseCategoryTotal(label: AppStrings.expenseCategoryGoods, cents: 70000),
  ExpenseCategoryTotal(label: AppStrings.expenseCategoryRent, cents: 15000),
  ExpenseCategoryTotal(
    label: AppStrings.expenseCategoryOperations,
    cents: 6000,
  ),
  ExpenseCategoryTotal(
    label: AppStrings.expenseCategoryTransport,
    cents: 4000,
  ),
];

const List<ExpenseCategoryTotal> _weeklyCategories = [
  ExpenseCategoryTotal(label: AppStrings.expenseCategoryGoods, cents: 18000),
  ExpenseCategoryTotal(
    label: AppStrings.expenseCategoryOperations,
    cents: 4800,
  ),
  ExpenseCategoryTotal(
    label: AppStrings.expenseCategoryTransport,
    cents: 4000,
  ),
];
