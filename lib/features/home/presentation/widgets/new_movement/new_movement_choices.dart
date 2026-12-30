import 'package:daftare/core/constants/app_strings.dart';

enum IncomeCategory { sales, services, other }

enum ExpenseCategory {
  rent,
  operations,
  goods,
  wages,
  transport,
  maintenance,
  other,
}

String incomeCategoryLabel(IncomeCategory category) => switch (category) {
      IncomeCategory.sales => AppStrings.incomeCategorySales,
      IncomeCategory.services => AppStrings.incomeCategoryServices,
      IncomeCategory.other => AppStrings.incomeCategoryOther,
    };

IncomeCategory incomeCategoryFromLabel(String? label) {
  for (final category in IncomeCategory.values) {
    if (incomeCategoryLabel(category) == label) return category;
  }
  return IncomeCategory.sales;
}

String expenseCategoryLabel(ExpenseCategory category) => switch (category) {
      ExpenseCategory.rent => AppStrings.expenseCategoryRent,
      ExpenseCategory.operations => AppStrings.expenseCategoryOperations,
      ExpenseCategory.goods => AppStrings.expenseCategoryGoods,
      ExpenseCategory.wages => AppStrings.expenseCategoryWages,
      ExpenseCategory.transport => AppStrings.expenseCategoryTransport,
      ExpenseCategory.maintenance => AppStrings.expenseCategoryMaintenance,
      ExpenseCategory.other => AppStrings.expenseCategoryOther,
    };

/// API keys for expense categories. The form names stay as the design labels.
String expenseCategoryKey(ExpenseCategory category) => switch (category) {
      ExpenseCategory.rent => 'rent',
      ExpenseCategory.operations => 'operating',
      ExpenseCategory.goods => 'purchases',
      ExpenseCategory.wages => 'salaries',
      ExpenseCategory.transport => 'transport',
      ExpenseCategory.maintenance => 'maintenance',
      ExpenseCategory.other => 'other',
    };

ExpenseCategory expenseCategoryFromKey(String? key) => switch (key) {
      'operating' => ExpenseCategory.operations,
      'purchases' => ExpenseCategory.goods,
      'salaries' => ExpenseCategory.wages,
      'rent' => ExpenseCategory.rent,
      'transport' => ExpenseCategory.transport,
      'maintenance' => ExpenseCategory.maintenance,
      _ => ExpenseCategory.other,
    };

IncomeCategory incomeCategoryFromKey(String? key) => switch (key) {
      'services' => IncomeCategory.services,
      'other' => IncomeCategory.other,
      _ => IncomeCategory.sales,
    };
