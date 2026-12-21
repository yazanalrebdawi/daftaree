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
