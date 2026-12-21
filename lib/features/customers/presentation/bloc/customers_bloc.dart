import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_event.dart';
import 'package:daftare/features/customers/presentation/bloc/customers_state.dart';

/// Owns the customers shown in the app for this session.
class CustomersBloc extends Bloc<CustomersEvent, CustomersState> {
  CustomersBloc() : super(const CustomersState()) {
    on<CustomerAddRequested>(_onAddRequested);
    on<CustomerDeleteRequested>(_onDeleteRequested);
  }

  var _nextId = 1;

  void _onAddRequested(
    CustomerAddRequested event,
    Emitter<CustomersState> emit,
  ) {
    final name = event.name.trim();
    if (name.isEmpty) return;

    final now = DateTime.now();
    final phone = event.phone.trim();
    final customer = CustomerModel(
      id: _nextId,
      name: name,
      phone: phone.isEmpty ? null : phone,
      balanceUsd: Decimal.zero,
      createdAt: now,
      updatedAt: now,
    );
    _nextId += 1;
    emit(
      CustomersState(
        customers: [customer, ...state.customers],
      ),
    );
  }

  void _onDeleteRequested(
    CustomerDeleteRequested event,
    Emitter<CustomersState> emit,
  ) {
    emit(
      CustomersState(
        customers: [
          for (final customer in state.customers)
            if (customer.id != event.id) customer,
        ],
      ),
    );
  }
}
