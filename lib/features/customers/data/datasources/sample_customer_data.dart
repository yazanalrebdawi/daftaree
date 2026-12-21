import 'package:decimal/decimal.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';

/// Placeholder customers until the API data source is added.
List<CustomerModel> sampleCustomers(DateTime now) => [
      CustomerModel(
        id: 1,
        name: 'أحمد المحمود',
        balanceUsd: Decimal.parse('120.00'),
        lastTransactionAt: now.subtract(const Duration(days: 2)),
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
      CustomerModel(
        id: 2,
        name: 'محل البركة',
        balanceUsd: Decimal.parse('220.00'),
        lastTransactionAt: now,
        createdAt: now,
        updatedAt: now,
      ),
      CustomerModel(
        id: 3,
        name: 'سامر الحلاق',
        balanceUsd: Decimal.zero,
        lastTransactionAt: now.subtract(const Duration(days: 5)),
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 5)),
      ),
    ];
