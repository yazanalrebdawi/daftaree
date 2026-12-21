import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/features/customers/data/models/customer_response_model.dart';
import 'package:daftare/features/customers/data/models/customers_page_model.dart';
import 'package:daftare/features/customers/params/customer_write_params.dart';
import 'package:daftare/features/customers/params/customers_list_params.dart';

abstract class CustomersRemoteDataSource {
  Future<CustomersPageModel> getCustomers(CustomersListParams params);

  Future<CustomerResponseModel> createCustomer(CustomerWriteParams params);

  Future<CustomerResponseModel> getCustomer(int id);

  Future<CustomerResponseModel> updateCustomer(
    int id,
    CustomerWriteParams params,
  );

  Future<MessageModel> deleteCustomer(int id);
}
