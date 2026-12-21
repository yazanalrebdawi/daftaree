import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_event.dart';
import 'package:daftare/features/invoices/presentation/bloc/invoices_state.dart';

/// Owns the invoices shown in the app for this session.
class InvoicesBloc extends Bloc<InvoicesEvent, InvoicesState> {
  InvoicesBloc() : super(const InvoicesState()) {
    on<InvoiceAddRequested>(_onAddRequested);
    on<InvoiceCancelRequested>(_onCancelRequested);
  }

  var _nextNumber = 1;

  void _onAddRequested(
    InvoiceAddRequested event,
    Emitter<InvoicesState> emit,
  ) {
    final name = event.customerName.trim();
    final description = event.itemDescription.trim();
    if (name.isEmpty || description.isEmpty) return;
    if (event.quantity <= 0 || event.unitPriceCents <= 0) return;

    final cash = event.paymentMethod == InvoicePaymentMethod.cash;
    final totalCents = event.quantity * event.unitPriceCents;
    final number = 'INV-${_nextNumber.toString().padLeft(3, '0')}';
    _nextNumber += 1;

    final invoice = Invoice(
      number: number,
      customerName: name,
      itemDescription: description,
      quantity: event.quantity,
      unitPriceCents: event.unitPriceCents,
      status: cash ? InvoiceStatus.paid : InvoiceStatus.unpaid,
      issuedAt: DateTime.now(),
      paymentMethod: event.paymentMethod,
      paidCents: cash ? totalCents : 0,
    );
    emit(InvoicesState(invoices: [invoice, ...state.invoices]));
  }

  void _onCancelRequested(
    InvoiceCancelRequested event,
    Emitter<InvoicesState> emit,
  ) {
    emit(
      InvoicesState(
        invoices: [
          for (final invoice in state.invoices)
            if (invoice.number == event.number &&
                !invoice.cancelBlocked &&
                !invoice.isVoided)
              invoice.voidedCopy(DateTime.now())
            else
              invoice,
        ],
      ),
    );
  }
}
