import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';
import 'package:daftare/features/auth/data/models/user_response_model.dart';
import 'package:daftare/features/auth/params/change_password_params.dart';
import 'package:daftare/features/auth/params/delete_account_params.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/params/register_params.dart';
import 'package:daftare/features/auth/params/update_profile_params.dart';

abstract class AuthRemoteDataSource {
  Future<AuthSessionModel> register(RegisterParams params);

  Future<AuthSessionModel> login(LoginParams params);

  Future<UserResponseModel> getMe();

  Future<UserResponseModel> updateMe(UpdateProfileParams params);

  Future<MessageModel> changePassword(ChangePasswordParams params);

  Future<MessageModel> deleteAccount(DeleteAccountParams params);

  Future<MessageModel> logout();
}
