import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';
import 'package:daftare/features/auth/data/models/user_response_model.dart';
import 'package:daftare/features/auth/params/change_password_params.dart';
import 'package:daftare/features/auth/params/delete_account_params.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/params/register_params.dart';
import 'package:daftare/features/auth/params/update_profile_params.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<AuthSessionModel> register(RegisterParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.authRegister,
          body: params.toJson(),
        ),
      ),
      fromBody: AuthSessionModel.fromJson,
    );
  }

  @override
  Future<AuthSessionModel> login(LoginParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(
          url: ApiEndpoints.authLogin,
          body: params.toJson(),
        ),
      ),
      fromBody: AuthSessionModel.fromJson,
    );
  }

  @override
  Future<UserResponseModel> getMe() {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(url: ApiEndpoints.authMe),
      ),
      fromBody: UserResponseModel.fromJson,
    );
  }

  @override
  Future<UserResponseModel> updateMe(UpdateProfileParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.put(
        ApiRequest(
          url: ApiEndpoints.authMe,
          body: params.toJson(),
        ),
      ),
      fromBody: UserResponseModel.fromJson,
    );
  }

  @override
  Future<MessageModel> changePassword(ChangePasswordParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.put(
        ApiRequest(
          url: ApiEndpoints.authPassword,
          body: params.toJson(),
        ),
      ),
      fromBody: MessageModel.fromJson,
    );
  }

  @override
  Future<MessageModel> deleteAccount(DeleteAccountParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.delete(
        ApiRequest(
          url: ApiEndpoints.authMe,
          body: params.toJson(),
        ),
      ),
      fromBody: MessageModel.fromJson,
    );
  }

  @override
  Future<MessageModel> logout() {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.post(
        ApiRequest(url: ApiEndpoints.authLogout),
      ),
      fromBody: MessageModel.fromJson,
    );
  }
}
