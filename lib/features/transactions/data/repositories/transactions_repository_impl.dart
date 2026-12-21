import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/pagination/paginated_list.dart';
import 'package:daftare/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:daftare/features/transactions/data/models/categories_model.dart';
import 'package:daftare/features/transactions/data/models/parse_result_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:daftare/features/transactions/data/models/transaction_response_model.dart';
import 'package:daftare/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:daftare/features/transactions/params/parse_text_params.dart';
import 'package:daftare/features/transactions/params/transaction_write_params.dart';
import 'package:daftare/features/transactions/params/transactions_list_params.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  TransactionsRepositoryImpl({required this.remoteDataSource});

  final TransactionsRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, PaginatedList<TransactionModel>>> getTransactions(
    TransactionsListParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.getTransactions(params));
  }

  @override
  Future<Either<Failure, TransactionResponseModel>> createTransaction(
    TransactionWriteParams params,
  ) {
    return guardRepositoryCall(
      () => remoteDataSource.createTransaction(params),
    );
  }

  @override
  Future<Either<Failure, TransactionResponseModel>> getTransaction(int id) {
    return guardRepositoryCall(() => remoteDataSource.getTransaction(id));
  }

  @override
  Future<Either<Failure, TransactionResponseModel>> updateTransaction(
    int id,
    TransactionWriteParams params,
  ) {
    return guardRepositoryCall(
      () => remoteDataSource.updateTransaction(id, params),
    );
  }

  @override
  Future<Either<Failure, MessageModel>> deleteTransaction(int id) {
    return guardRepositoryCall(() => remoteDataSource.deleteTransaction(id));
  }

  @override
  Future<Either<Failure, ParseResultModel>> parseText(ParseTextParams params) {
    return guardRepositoryCall(() => remoteDataSource.parseText(params));
  }

  @override
  Future<Either<Failure, CategoriesModel>> getCategories() {
    return guardRepositoryCall(remoteDataSource.getCategories);
  }
}
