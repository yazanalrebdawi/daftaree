import 'package:equatable/equatable.dart';

sealed class CustomersEvent extends Equatable {
  const CustomersEvent();
}

/// The user saved a new customer from the add sheet.
final class CustomerAddRequested extends CustomersEvent {
  const CustomerAddRequested({required this.name, required this.phone});

  final String name;
  final String phone;

  @override
  List<Object?> get props => [name, phone];
}

/// The user confirmed deleting a settled customer.
final class CustomerDeleteRequested extends CustomersEvent {
  const CustomerDeleteRequested(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
