import 'package:equatable/equatable.dart';
import 'package:daftare/features/invoices/data/models/invoice_model.dart';

/// Invoices for this session. Nothing is stored beyond it.
class InvoicesState extends Equatable {
  const InvoicesState({this.invoices = const []});

  final List<InvoiceModel> invoices;

  @override
  List<Object?> get props => [invoices];
}
