import 'package:decimal/decimal.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/reports/data/models/expense_category_total_model.dart';
import 'package:daftare/features/reports/data/models/report_chart_point_model.dart';
import 'package:daftare/features/reports/helpers/report_period.dart';

ReportChartPointModel _point(String label, String income, String expense) {
  final incomeUsd = Decimal.parse(income);
  final expenseUsd = Decimal.parse(expense);
  return ReportChartPointModel(
    label: label,
    from: '',
    to: '',
    incomeUsd: incomeUsd,
    expenseUsd: expenseUsd,
    netProfitUsd: incomeUsd - expenseUsd,
  );
}

/// Placeholder report buckets until the API data source is added.
/// Monthly totals: income $2,400.00, expenses $950.00.
List<ReportChartPointModel> sampleReportBuckets(ReportPeriod period) =>
    switch (period) {
      ReportPeriod.monthly => _monthly,
      ReportPeriod.weekly => _weekly,
    };

final List<ReportChartPointModel> _monthly = [
  _point('أسبوع 1', '450.00', '200.00'),
  _point('أسبوع 2', '650.00', '250.00'),
  _point('أسبوع 3', '500.00', '150.00'),
  _point('أسبوع 4', '800.00', '350.00'),
];

final List<ReportChartPointModel> _weekly = [
  _point('سبت', '120.00', '20.00'),
  _point('أحد', '45.00', '0.00'),
  _point('إثنين', '80.00', '15.00'),
  _point('ثلاثاء', '0.00', '8.00'),
  _point('أربعاء', '65.00', '0.00'),
  _point('خميس', '110.00', '12.00'),
  _point('جمعة', '30.00', '5.00'),
];

/// Category bars under the chart. Amounts sum to that period's expenses.
List<ExpenseCategoryTotalModel> sampleExpenseCategories(ReportPeriod period) =>
    switch (period) {
      ReportPeriod.monthly => _monthlyCategories,
      ReportPeriod.weekly => _weeklyCategories,
    };

final List<ExpenseCategoryTotalModel> _monthlyCategories = [
  ExpenseCategoryTotalModel(
    category: 'goods',
    label: AppStrings.expenseCategoryGoods,
    amountUsd: Decimal.parse('700.00'),
  ),
  ExpenseCategoryTotalModel(
    category: 'rent',
    label: AppStrings.expenseCategoryRent,
    amountUsd: Decimal.parse('150.00'),
  ),
  ExpenseCategoryTotalModel(
    category: 'operations',
    label: AppStrings.expenseCategoryOperations,
    amountUsd: Decimal.parse('60.00'),
  ),
  ExpenseCategoryTotalModel(
    category: 'transport',
    label: AppStrings.expenseCategoryTransport,
    amountUsd: Decimal.parse('40.00'),
  ),
];

final List<ExpenseCategoryTotalModel> _weeklyCategories = [
  ExpenseCategoryTotalModel(
    category: 'goods',
    label: AppStrings.expenseCategoryGoods,
    amountUsd: Decimal.parse('180.00'),
  ),
  ExpenseCategoryTotalModel(
    category: 'operations',
    label: AppStrings.expenseCategoryOperations,
    amountUsd: Decimal.parse('48.00'),
  ),
  ExpenseCategoryTotalModel(
    category: 'transport',
    label: AppStrings.expenseCategoryTransport,
    amountUsd: Decimal.parse('40.00'),
  ),
];
