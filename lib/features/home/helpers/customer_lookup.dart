import 'package:daftare/features/customers/data/models/customer_model.dart';

List<String> customerNames(List<CustomerModel> customers) => [
      for (final customer in customers) customer.name,
    ];

List<CustomerModel> mergeCustomers(
  List<CustomerModel> primary,
  List<CustomerModel> extra,
) {
  final byId = <int, CustomerModel>{
    for (final customer in primary) customer.id: customer,
  };
  for (final customer in extra) {
    byId.putIfAbsent(customer.id, () => customer);
  }
  return byId.values.toList();
}

int? customerIdByName(List<CustomerModel> customers, String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return null;
  for (final customer in customers) {
    if (customer.name == trimmed) return customer.id;
  }
  return null;
}

String? customerNameById(List<CustomerModel> customers, int? id) {
  if (id == null) return null;
  for (final customer in customers) {
    if (customer.id == id) return customer.name;
  }
  return null;
}
