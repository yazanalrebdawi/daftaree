import 'package:decimal/decimal.dart';
import 'package:daftare/features/customers/data/models/customer_model.dart';

bool customerOwes(CustomerModel customer) =>
    customer.balanceUsd > Decimal.zero;

DateTime customerLastMovementAt(CustomerModel customer) =>
    customer.lastTransactionAt ?? customer.createdAt;

String customerPhone(CustomerModel customer) => customer.phone?.trim() ?? '';
