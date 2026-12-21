import 'package:equatable/equatable.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

sealed class InvoicesEvent extends Equatable {
  const InvoicesEvent();
}

/// The user issued a new invoice from the add sheet.
final class InvoiceAddRequested extends InvoicesEvent {
  const InvoiceAddRequested({
    required this.customerName,
    required this.itemDescription,
    required this.quantity,
    required this.unitPriceCents,
    required this.paymentMethod,
  });

  final String customerName;
  final String itemDescription;
  final int quantity;
  final int unitPriceCents;
  final InvoicePaymentMethod paymentMethod;

  @override
  List<Object?> get props => [
        customerName,
        itemDescription,
        quantity,
        unitPriceCents,
        paymentMethod,
      ];
}

/// The user confirmed cancelling an invoice that is allowed to be voided.
final class InvoiceCancelRequested extends InvoicesEvent {
  const InvoiceCancelRequested(this.number);

  final String number;

  @override
  List<Object?> get props => [number];
}
