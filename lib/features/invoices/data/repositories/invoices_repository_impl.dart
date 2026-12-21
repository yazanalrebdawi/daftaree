import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source.dart';
import 'package:daftare/features/invoices/data/models/cancel_invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_details_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_page_model.dart';
import 'package:daftare/features/invoices/domain/repositories/invoices_repository.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/invoices_list_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';

class InvoicesRepositoryImpl implements InvoicesRepository {
  InvoicesRepositoryImpl({required this.remoteDataSource});

  final InvoicesRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, InvoicesPageModel>> getInvoices(
    InvoicesListParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.getInvoices(params));
  }

  @override
  Future<Either<Failure, InvoiceDetailsModel>> createInvoice(
    CreateInvoiceParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.createInvoice(params));
  }

  @override
  Future<Either<Failure, InvoiceDetailsModel>> getInvoice(int id) {
    return guardRepositoryCall(() => remoteDataSource.getInvoice(id));
  }

  @override
  Future<Either<Failure, CancelInvoiceModel>> cancelInvoice(int id) {
    return guardRepositoryCall(() => remoteDataSource.cancelInvoice(id));
  }

  @override
  Future<Either<Failure, InvoiceDetailsModel>> issueInvoiceFromSale(
    int transactionId,
    IssueInvoiceFromSaleParams params,
  ) {
    return guardRepositoryCall(
      () => remoteDataSource.issueInvoiceFromSale(transactionId, params),
    );
  }
}
