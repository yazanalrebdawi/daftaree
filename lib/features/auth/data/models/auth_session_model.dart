import 'package:daftare/core/network/json_read.dart';
import 'package:daftare/features/auth/data/models/user_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session_model.freezed.dart';

@Freezed(fromJson: true, toJson: false)
class AuthSessionModel with _$AuthSessionModel {
  const AuthSessionModel._();

  const factory AuthSessionModel({
    required UserModel user,
    required String token,
  }) = _AuthSessionModel;

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) =>
      AuthSessionModel(
        user: UserModel.fromJson(jsonMap(json['user'])),
        token: jsonString(json['token']),
      );

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'token': token,
      };
}

_$AuthSessionModelImpl _$$AuthSessionModelImplFromJson(
  Map<String, dynamic> json,
) =>
    AuthSessionModel.fromJson(json) as _$AuthSessionModelImpl;
