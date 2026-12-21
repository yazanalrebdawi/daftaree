import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/models/message_model.dart';
import 'package:daftare/features/auth/data/models/auth_session_model.dart';
import 'package:daftare/features/auth/data/models/user_response_model.dart';
import 'package:daftare/features/auth/params/change_password_params.dart';
import 'package:daftare/features/auth/params/delete_account_params.dart';
import 'package:daftare/features/auth/params/login_params.dart';
import 'package:daftare/features/auth/params/register_params.dart';
import 'package:daftare/features/auth/params/update_profile_params.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthSessionModel>> register(RegisterParams params);

  Future<Either<Failure, AuthSessionModel>> login(LoginParams params);

  Future<Either<Failure, UserResponseModel>> getMe();

  Future<Either<Failure, UserResponseModel>> updateMe(
    UpdateProfileParams params,
  );

  Future<Either<Failure, MessageModel>> changePassword(
    ChangePasswordParams params,
  );

  Future<Either<Failure, MessageModel>> deleteAccount(
    DeleteAccountParams params,
  );

  Future<Either<Failure, MessageModel>> logout();
}
