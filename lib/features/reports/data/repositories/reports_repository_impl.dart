import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/core/network/helpers/repository_guard.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/domain/repositories/reports_repository.dart';
import 'package:daftare/features/reports/params/report_summary_params.dart';

class ReportsRepositoryImpl implements ReportsRepository {
  ReportsRepositoryImpl({required this.remoteDataSource});

  final ReportsRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, ReportSummaryModel>> getSummary(
    ReportSummaryParams params,
  ) {
    return guardRepositoryCall(() => remoteDataSource.getSummary(params));
  }
}
