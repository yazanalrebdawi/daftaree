import 'package:daftare/features/invoices/data/models/cancel_invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_details_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_page_model.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/invoices_list_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';

abstract class InvoicesRemoteDataSource {
  Future<InvoicesPageModel> getInvoices(InvoicesListParams params);

  Future<InvoiceDetailsModel> createInvoice(CreateInvoiceParams params);

  Future<InvoiceDetailsModel> getInvoice(int id);

  Future<CancelInvoiceModel> cancelInvoice(int id);

  Future<InvoiceDetailsModel> issueInvoiceFromSale(
    int transactionId,
    IssueInvoiceFromSaleParams params,
  );
}
