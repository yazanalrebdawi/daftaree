import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/features/invoices/data/models/cancel_invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_details_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_page_model.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/invoices_list_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';

abstract class InvoicesRepository {
  Future<Either<Failure, InvoicesPageModel>> getInvoices(
    InvoicesListParams params,
  );

  Future<Either<Failure, InvoiceDetailsModel>> createInvoice(
    CreateInvoiceParams params,
  );

  Future<Either<Failure, InvoiceDetailsModel>> getInvoice(int id);

  Future<Either<Failure, CancelInvoiceModel>> cancelInvoice(int id);

  Future<Either<Failure, InvoiceDetailsModel>> issueInvoiceFromSale(
    int transactionId,
    IssueInvoiceFromSaleParams params,
  );
}
