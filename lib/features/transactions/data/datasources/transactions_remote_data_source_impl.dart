import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:daftare/features/transactions/data/models/categories_model.dart';
import 'package:daftare/features/transactions/data/models/parse_result_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_response_model.dart';
import 'package:daftare/features/transactions/params/parse_text_params.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';
import 'package:daftare/features/transactions/params/transactions_list_params.dart';

class TransactionsRemoteDataSourceImpl implements TransactionsRemoteDataSource {
  TransactionsRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<PaginatedList<TransactionModel>> getTransactions(
    TransactionsListParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiEndpoints.transactions,
          params: params.toQuery(),
        ),
      ),
      fromBody: (body) => parseLaravelPage(body, TransactionModel.fromJson),
    );
  }

  @override
  Future<TransactionResponseModel> createTransaction(
    TransactionWriteParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.transactions,
          body: params.toJson(),
        ),
      ),
      fromBody: TransactionResponseModel.fromJson,
    );
  }

  @override
  Future<TransactionResponseModel> getTransaction(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.transactionById(id)),
      ),
      fromBody: TransactionResponseModel.fromJson,
    );
  }

  @override
  Future<TransactionResponseModel> updateTransaction(
    int id,
    TransactionWriteParams params,
  ) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.put(
        ApiRequest(
          url: ApiEndpoints.transactionById(id),
          body: params.toJson(),
        ),
      ),
      fromBody: TransactionResponseModel.fromJson,
    );
  }

  @override
  Future<MessageModel> deleteTransaction(int id) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.delete(
        ApiRequest(url: ApiEndpoints.transactionById(id)),
      ),
      fromBody: MessageModel.fromJson,
    );
  }

  @override
  Future<ParseResultModel> parseText(ParseTextParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.parserParse,
          body: params.toJson(),
        ),
      ),
      fromBody: ParseResultModel.fromJson,
    );
  }

  @override
  Future<CategoriesModel> getCategories() {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.categories),
      ),
      fromBody: CategoriesModel.fromJson,
    );
  }
}
