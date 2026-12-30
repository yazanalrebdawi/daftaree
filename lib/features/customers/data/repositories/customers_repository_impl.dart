import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/features/customers/data/datasources/customers_remote_data_source.dart';
import 'package:daftare/features/customers/data/models/customer_response_model.dart';
import 'package:daftare/features/customers/data/models/customers_page_model.dart';
import 'package:daftare/features/customers/data/models/customers_search_page_model.dart';
import 'package:daftare/features/customers/domain/repositories/customers_repository.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/params/customers_list_params.dart';
import 'package:daftare/features/customers/params/customers_search_params.dart';

class CustomersRepositoryImpl implements CustomersRepository {
  CustomersRepositoryImpl({required this.remoteDataSource});

  final CustomersRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, CustomersPageModel>> getCustomers(
    CustomersListParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.getCustomers(params));
  }

  @override
  Future<Either<Failure, CustomersSearchPageModel>> searchCustomers(
    CustomersSearchParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.searchCustomers(params));
  }

  @override
  Future<Either<Failure, CustomerResponseModel>> createCustomer(
    CustomerWriteParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.createCustomer(params));
  }

  @override
  Future<Either<Failure, CustomerResponseModel>> getCustomer(int id) {
    return guardRepositoryCall(() => remoteDataSource.getCustomer(id));
  }

  @override
  Future<Either<Failure, CustomerResponseModel>> updateCustomer(
    int id,
    CustomerWriteParams params,
  ) {
    return guardRepositoryCall(
      () => remoteDataSource.updateCustomer(id, params),
    );
  }

  @override
  Future<Either<Failure, MessageModel>> deleteCustomer(int id) {
    return guardRepositoryCall(() => remoteDataSource.deleteCustomer(id));
  }
}
