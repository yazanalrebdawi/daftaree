import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/invoices/data/datasources/invoices_remote_data_source.dart';
import 'package:daftare/features/invoices/data/models/cancel_invoice_model.dart';
import 'package:daftare/features/invoices/data/models/invoice_details_model.dart';
import 'package:daftare/features/invoices/data/models/invoices_page_model.dart';
import 'package:daftare/features/invoices/params/create_invoice_params.dart';
import 'package:daftare/features/invoices/params/invoices_list_params.dart';
import 'package:daftare/features/invoices/params/issue_invoice_from_sale_params.dart';

class InvoicesRemoteDataSourceImpl implements InvoicesRemoteDataSource {
  InvoicesRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<InvoicesPageModel> getInvoices(InvoicesListParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiEndpoints.invoices,
          params: params.toQuery(),
        ),
      ),
      fromBody: (body) {
        final page = InvoicesPageModel.fromJson(body);
        final meta = body['meta'];
        final metaMap = meta is Map ? Map<String, dynamic>.from(meta) : body;
        return page.copyWith(
          total: (metaMap['total'] as num?)?.toInt() ?? 0,
          currentPage: (metaMap['current_page'] as num?)?.toInt() ?? 1,
          lastPage: (metaMap['last_page'] as num?)?.toInt() ?? 1,
        );
      },
    );
  }

  @override
  Future<InvoiceDetailsModel> createInvoice(CreateInvoiceParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.invoices,
          body: params.toJson(),
        ),
      ),
      fromBody: InvoiceDetailsModel.fromJson,
    );
  }

  @override
  Future<InvoiceDetailsModel> getInvoice(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.invoiceById(id)),
      ),
      fromBody: InvoiceDetailsModel.fromJson,
    );
  }

  @override
  Future<CancelInvoiceModel> cancelInvoice(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(url: ApiEndpoints.invoiceCancel(id)),
      ),
      fromBody: CancelInvoiceModel.fromJson,
    );
  }

  @override
  Future<InvoiceDetailsModel> issueInvoiceFromSale(
    int transactionId,
    IssueInvoiceFromSaleParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.transactionInvoice(transactionId),
          body: params.toJson(),
        ),
      ),
      fromBody: InvoiceDetailsModel.fromJson,
    );
  }
}
