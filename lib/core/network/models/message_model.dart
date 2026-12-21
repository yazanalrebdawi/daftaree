import 'package:daftare/core/network/json_read.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class MessageModel with _$MessageModel {
  const MessageModel._();

  const factory MessageModel({
    required String message,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      MessageModel(message: jsonString(json['message']));

  Map<String, dynamic> toJson() => {
        'message': message,
      };
}

_$MessageModelImpl _$$MessageModelImplFromJson(Map<String, dynamic> json) =>
    MessageModel.fromJson(json) as _$MessageModelImpl;
