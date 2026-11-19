import 'package:daftare/features/customers/domain/entities/customer.dart';

/// Placeholder customers until the API data source is added.
List<Customer> sampleCustomers(DateTime now) => [
      Customer(
        id: '1',
        name: 'أحمد المحمود',
        balanceCents: 12000,
        lastMovementAt: now.subtract(const Duration(days: 2)),
      ),
      Customer(
        id: '2',
        name: 'محل البركة',
        balanceCents: 22000,
        lastMovementAt: now,
      ),
      Customer(
        id: '3',
        name: 'سامر الحلاق',
        balanceCents: 0,
        lastMovementAt: now.subtract(const Duration(days: 5)),
      ),
    ];
