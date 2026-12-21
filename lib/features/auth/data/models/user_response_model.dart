import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_response_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class UserResponseModel with _$UserResponseModel {
  const UserResponseModel._();

  const factory UserResponseModel({
    required UserModel user,
  }) = _UserResponseModel;

  factory UserResponseModel.fromJson(Map<String, dynamic> json) =>
      UserResponseModel(
        user: UserModel.fromJson(jsonMap(json['user'])),
      );

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
      };
}

_$UserResponseModelImpl _$$UserResponseModelImplFromJson(
  Map<String, dynamic> json,
) =>
    UserResponseModel.fromJson(json) as _$UserResponseModelImpl;
