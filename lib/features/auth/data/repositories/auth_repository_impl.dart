import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/core/network/models/message_model.dart';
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
  AuthRepositoryImpl({required this.remoteDataSource});

  final AuthRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, AuthSessionModel>> register(RegisterParams params) {
    return guardRepositoryCall(() => remoteDataSource.register(params));
  }

  @override
  Future<Either<Failure, AuthSessionModel>> login(LoginParams params) {
    return guardRepositoryCall(() => remoteDataSource.login(params));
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
    return guardRepositoryCall(() => remoteDataSource.deleteAccount(params));
  }

  @override
  Future<Either<Failure, MessageModel>> logout() {
    return guardRepositoryCall(remoteDataSource.logout);
  }
}
