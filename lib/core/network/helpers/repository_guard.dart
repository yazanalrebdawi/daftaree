import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:daftare/core/network/extensions/exception_extension.dart';
import 'package:daftare/core/network/failures/failures.dart';

/// Maps thrown data-layer exceptions into [Either]<[Failure], [T]>.
/// Use only in repositories (Convention A).
Future<Either<Failure, T>> guardRepositoryCall<T>(
  Future<T> Function() call,
) async {
  try {
    return Right(await call());
  } on DioException catch (e) {
    return Left(Failure.fromException(e));
  } on Exception catch (e) {
    return Left(e.toFailure());
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}
