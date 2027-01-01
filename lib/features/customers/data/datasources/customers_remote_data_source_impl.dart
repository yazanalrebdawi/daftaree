import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source.dart';
import 'package:daftare/features/customers/data/models/customer_response_model.dart';
import 'package:daftare/features/customers/data/models/customers_page_model.dart';
import 'package:daftare/features/customers/data/models/customers_search_page_model.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/params/customers_list_params.dart';
import 'package:daftare/features/customers/params/customers_search_params.dart';

class CustomersRemoteDataSourceImpl implements CustomersRemoteDataSource {
  CustomersRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<CustomersPageModel> getCustomers(CustomersListParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiEndpoints.customers,
          params: params.toQuery(),
        ),
      ),
      fromBody: (body) {
        final page = CustomersPageModel.fromJson(body);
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
  Future<CustomersSearchPageModel> searchCustomers(
    CustomersSearchParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        // The backend has no /customers/search: search is the `search`
        // filter of GET /customers.
        ApiRequest(
          url: ApiEndpoints.customers,
          params: params.toQuery(),
        ),
      ),
      fromBody: CustomersSearchPageModel.fromJson,
    );
  }

  @override
  Future<CustomerResponseModel> createCustomer(CustomerWriteParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.customers,
          body: params.toJson(),
        ),
      ),
      fromBody: CustomerResponseModel.fromJson,
    );
  }

  @override
  Future<CustomerResponseModel> getCustomer(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.customerById(id)),
      ),
      fromBody: CustomerResponseModel.fromJson,
    );
  }

  @override
  Future<CustomerResponseModel> updateCustomer(
    int id,
    CustomerWriteParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.put(
        ApiRequest(
          url: ApiEndpoints.customerById(id),
          body: params.toJson(),
        ),
      ),
      fromBody: CustomerResponseModel.fromJson,
    );
  }

  @override
  Future<MessageModel> deleteCustomer(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.delete(
        ApiRequest(url: ApiEndpoints.customerById(id)),
      ),
      fromBody: MessageModel.fromJson,
    );
  }
}
