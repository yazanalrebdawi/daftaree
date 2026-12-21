import 'package:equatable/equatable.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';

/// Customers for this session. Nothing is stored beyond it.
class CustomersState extends Equatable {
  const CustomersState({this.customers = const []});

  final List<CustomerModel> customers;

  @override
  List<Object?> get props => [customers];
}
