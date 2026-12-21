import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/params/report_summary_params.dart';

abstract class ReportsRemoteDataSource {
  Future<ReportSummaryModel> getSummary(ReportSummaryParams params);
}
