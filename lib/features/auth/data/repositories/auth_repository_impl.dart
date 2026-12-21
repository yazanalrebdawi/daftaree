import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/core/network/network/app_dio.dart';
import 'package:daftare/core/store/app_cash_keys.dart';
import 'package:daftare/core/store/secure_storage_service.dart';
import 'package:daftare/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';
import 'package:daftare/features/auth/data/models/user_response_model.dart';
import 'package:daftare/features/auth/domain/repositories/auth_repository.dart';
import 'package:daftare/features/auth/params/change_password_params.dart';
import 'package:daftare/features/auth/params/delete_account_params.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/params/register_params.dart';
import 'package:daftare/features/auth/params/update_profile_params.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
    required this.appDio,
  });

  final AuthRemoteDataSource remoteDataSource;
  final SecureStorageService secureStorage;
  final AppDio appDio;

  Future<void> _persistSession(AuthSessionModel session) async {
    await secureStorage.write(AppCashKeys.accessToken, session.token);
    appDio.addTokenToHeader(session.token);
  }

  Future<void> _clearSession() async {
    await secureStorage.delete(AppCashKeys.accessToken);
    appDio.clearAuthorizationHeader();
  }

  @override
  Future<Either<Failure, AuthSessionModel>> register(RegisterParams params) {
    return guardRepositoryCall(() async {
      final session = await remoteDataSource.register(params);
      await _persistSession(session);
      return session;
    });
  }

  @override
  Future<Either<Failure, AuthSessionModel>> login(LoginParams params) {
    return guardRepositoryCall(() async {
      final session = await remoteDataSource.login(params);
      await _persistSession(session);
      return session;
    });
  }

  @override
  Future<Either<Failure, UserResponseModel>> getMe() {
    return guardRepositoryCall(remoteDataSource.getMe);
  }

  @override
  Future<Either<Failure, UserResponseModel>> updateMe(
    UpdateProfileParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.updateMe(params));
  }

  @override
  Future<Either<Failure, MessageModel>> changePassword(
    ChangePasswordParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.changePassword(params));
  }

  @override
  Future<Either<Failure, MessageModel>> deleteAccount(
    DeleteAccountParams params,
  ) {
    return guardRepositoryCall(() async {
      final result = await remoteDataSource.deleteAccount(params);
      await _clearSession();
      return result;
    });
  }

  @override
  Future<Either<Failure, MessageModel>> logout() {
    return guardRepositoryCall(() async {
      final result = await remoteDataSource.logout();
      await _clearSession();
      return result;
    });
  }
}
