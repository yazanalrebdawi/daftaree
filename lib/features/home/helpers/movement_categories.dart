import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/home/helpers/movement_choices.dart';
import 'package:daftare/features/transactions/data/models/categories_model.dart';
import 'package:daftare/features/transactions/data/models/category_model.dart';

List<CategoryModel> movementCategoriesForType(
  CategoriesModel? categories,
  MovementType type,
) {
  if (type == MovementType.customerPayment) return const [];
  if (categories != null) {
    final fromApi = type == MovementType.expense
        ? categories.expense
        : categories.income;
    if (fromApi.isNotEmpty) return fromApi;
  }
  return type == MovementType.expense
      ? _fallbackExpenseCategories
      : _fallbackIncomeCategories;
}

String defaultCategoryKey(MovementType type) => switch (type) {
      MovementType.income => 'sales',
      MovementType.expense => 'other',
      MovementType.customerPayment => '',
    };

const _fallbackIncomeCategories = [
  CategoryModel(key: 'sales', label: AppStrings.incomeCategorySales),
  CategoryModel(key: 'services', label: AppStrings.incomeCategoryServices),
  CategoryModel(key: 'other', label: AppStrings.incomeCategoryOther),
];

const _fallbackExpenseCategories = [
  CategoryModel(key: 'purchases', label: AppStrings.expenseCategoryGoods),
  CategoryModel(key: 'operating', label: AppStrings.expenseCategoryOperations),
  CategoryModel(key: 'rent', label: AppStrings.expenseCategoryRent),
  CategoryModel(key: 'salaries', label: AppStrings.expenseCategoryWages),
  CategoryModel(key: 'transport', label: AppStrings.expenseCategoryTransport),
  CategoryModel(
    key: 'maintenance',
    label: AppStrings.expenseCategoryMaintenance,
  ),
  CategoryModel(key: 'other', label: AppStrings.expenseCategoryOther),
];
