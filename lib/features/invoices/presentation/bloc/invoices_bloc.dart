import 'package:decimal/decimal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/features/invoices/data/models/invoice_customer_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_item_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';
import 'package:daftare/features/invoices/helpers/invoice_view.dart';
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

    final cash = event.paymentMethod == invoicePaymentCash;
    final totalCents = event.quantity * event.unitPriceCents;
    final unitPrice =
        (Decimal.fromInt(event.unitPriceCents) / Decimal.fromInt(100))
            .toDecimal();
    final total =
        (Decimal.fromInt(totalCents) / Decimal.fromInt(100)).toDecimal();
    final now = DateTime.now();
    final number = 'INV-${_nextNumber.toString().padLeft(3, '0')}';
    _nextNumber += 1;

    final invoice = InvoiceModel(
      id: _nextNumber - 1,
      number: number,
      status: cash ? invoiceStatusPaid : invoiceStatusUnpaid,
      statusLabel:
          cash ? AppStrings.invoiceStatusPaid : AppStrings.invoiceUnpaid,
      customer: InvoiceCustomerModel(name: name),
      currency: 'USD',
      paymentMethod: event.paymentMethod,
      total: total,
      totalUsd: total,
      remainingUsd: cash ? Decimal.zero : total,
      items: [
        InvoiceItemModel(
          id: 1,
          description: description,
          quantity: Decimal.fromInt(event.quantity),
          unitPrice: unitPrice,
          lineTotal: total,
        ),
      ],
      issuedAt: now,
      createdAt: now,
    );
    emit(InvoicesState(invoices: [invoice, ...state.invoices]));
  }

  void _onCancelRequested(
    InvoiceCancelRequested event,
    Emitter<InvoicesState> emit,
  ) {
    final now = DateTime.now();
    emit(
      InvoicesState(
        invoices: [
          for (final invoice in state.invoices)
            if (invoice.number == event.number && !invoiceIsCancelled(invoice))
              invoice.copyWith(
                status: invoiceStatusCancelled,
                statusLabel: AppStrings.invoiceVoided,
                cancelledAt: now,
                remainingUsd: Decimal.zero,
              )
            else
              invoice,
        ],
      ),
    );
  }
}
