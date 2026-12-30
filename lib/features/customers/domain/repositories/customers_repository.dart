import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/features/customers/data/models/customer_response_model.dart';
import 'package:daftare/features/customers/data/models/customers_page_model.dart';
import 'package:daftare/features/customers/data/models/customers_search_page_model.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/params/customers_list_params.dart';
import 'package:daftare/features/customers/params/customers_search_params.dart';

abstract class CustomersRepository {
  Future<Either<Failure, CustomersPageModel>> getCustomers(
    CustomersListParams params,
  );

  Future<Either<Failure, CustomersSearchPageModel>> searchCustomers(
    CustomersSearchParams params,
  );

  Future<Either<Failure, CustomerResponseModel>> createCustomer(
    CustomerWriteParams params,
  );

  Future<Either<Failure, CustomerResponseModel>> getCustomer(int id);

  Future<Either<Failure, CustomerResponseModel>> updateCustomer(
    int id,
    CustomerWriteParams params,
  );

  Future<Either<Failure, MessageModel>> deleteCustomer(int id);
}
