import 'package:equatable/equatable.dart';
import 'package:daftare/features/customers/domain/entities/customer.dart';

/// Customers for this session. Nothing is stored beyond it.
class CustomersState extends Equatable {
  const CustomersState({this.customers = const []});

  final List<Customer> customers;

  @override
  List<Object?> get props => [customers];
}
