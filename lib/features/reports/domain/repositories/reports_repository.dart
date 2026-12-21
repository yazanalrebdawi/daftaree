import 'package:dartz/dartz.dart';
import 'package:daftare/core/network/failures/failures.dart';
import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/params/report_summary_params.dart';

abstract class ReportsRepository {
  Future<Either<Failure, ReportSummaryModel>> getSummary(
    ReportSummaryParams params,
  );
}
