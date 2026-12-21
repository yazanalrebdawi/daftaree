import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/transactions/data/models/transaction_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_response_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class TransactionResponseModel with _$TransactionResponseModel {
  const TransactionResponseModel._();

  const factory TransactionResponseModel({
    required TransactionModel transaction,
  }) = _TransactionResponseModel;

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) =>
      TransactionResponseModel(
        transaction: TransactionModel.fromJson(jsonMap(json['transaction'])),
      );

  Map<String, dynamic> toJson() => {
        'transaction': transaction.toJson(),
      };
}

_$TransactionResponseModelImpl _$$TransactionResponseModelImplFromJson(
  Map<String, dynamic> json,
) =>
    TransactionResponseModel.fromJson(json) as _$TransactionResponseModelImpl;
