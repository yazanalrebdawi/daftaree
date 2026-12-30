import 'package:equatable/equatable.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';
import 'package:daftare/features/invoices/presentation/widgets/list/invoice_filter_chips.dart';

sealed class InvoicesEvent extends Equatable {
  const InvoicesEvent();

  @override
  List<Object?> get props => [];
}

/// Load the first page when the list has not been fetched yet.
final class InvoicesRequested extends InvoicesEvent {
  const InvoicesRequested();
}

/// Reload the first page with the current filter.
final class InvoicesRefreshed extends InvoicesEvent {
  const InvoicesRefreshed();
}

/// Retry after a failed first load.
final class InvoicesRetryRequested extends InvoicesEvent {
  const InvoicesRetryRequested();
}

/// Show every invoice, or only one payment status.
final class InvoicesFilterChanged extends InvoicesEvent {
  const InvoicesFilterChanged(this.filter);

  final InvoiceListFilter filter;

  @override
  List<Object?> get props => [filter];
}

/// Load the next page of the current filter.
final class InvoicesLoadMoreRequested extends InvoicesEvent {
  const InvoicesLoadMoreRequested();
}

/// The user issued a new invoice.
final class InvoiceCreateRequested extends InvoicesEvent {
  const InvoiceCreateRequested(this.params);

  final CreateInvoiceParams params;

  @override
  List<Object?> get props => [params];
}

/// Load one invoice and the shop header for details, PDF, and share.
final class InvoiceDetailsRequested extends InvoicesEvent {
  const InvoiceDetailsRequested(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

/// The user confirmed cancelling an invoice.
final class InvoiceCancelRequested extends InvoicesEvent {
  const InvoiceCancelRequested(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

/// Issue an invoice for a sale that is already saved.
final class InvoiceIssueFromSaleRequested extends InvoicesEvent {
  const InvoiceIssueFromSaleRequested({
    required this.transactionId,
    required this.params,
  });

  final int transactionId;
  final IssueInvoiceFromSaleParams params;

  @override
  List<Object?> get props => [transactionId, params];
}
