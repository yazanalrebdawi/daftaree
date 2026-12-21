import 'package:equatable/equatable.dart';
import 'package:daftare/features/invoices/domain/entities/invoice.dart';

/// Invoices for this session. Nothing is stored beyond it.
class InvoicesState extends Equatable {
  const InvoicesState({this.invoices = const []});

  final List<Invoice> invoices;

  @override
  List<Object?> get props => [invoices];
}
