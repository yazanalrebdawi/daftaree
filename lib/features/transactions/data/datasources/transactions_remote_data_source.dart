import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/pagination/paginated_list.dart';
import 'package:daftare/features/transactions/data/models/categories_model.dart';
import 'package:daftare/features/transactions/data/models/parse_result_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_response_model.dart';
import 'package:daftare/features/transactions/params/parse_text_params.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';
import 'package:daftare/features/transactions/params/transactions_list_params.dart';

abstract class TransactionsRemoteDataSource {
  Future<PaginatedList<TransactionModel>> getTransactions(
    TransactionsListParams params,
  );

  Future<TransactionResponseModel> createTransaction(
    TransactionWriteParams params,
  );

  Future<TransactionResponseModel> getTransaction(int id);

  Future<TransactionResponseModel> updateTransaction(
    int id,
    TransactionWriteParams params,
  );

  Future<MessageModel> deleteTransaction(int id);

  Future<ParseResultModel> parseText(ParseTextParams params);

  Future<CategoriesModel> getCategories();
}
