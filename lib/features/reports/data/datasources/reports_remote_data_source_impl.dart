import 'package:daftare/core/api/api_endpoints.dart';
import 'package:daftare/core/network/network.dart';
import 'package:daftare/core/network/network/api/api_call_manager.dart';
import 'package:daftare/core/network/network/api/api_request.dart';
import 'package:daftare/features/reports/data/datasources/reports_remote_data_source.dart';
import 'package:daftare/features/reports/data/models/report_summary_model.dart';
import 'package:daftare/features/reports/params/report_summary_params.dart';

class ReportsRemoteDataSourceImpl implements ReportsRemoteDataSource {
  ReportsRemoteDataSourceImpl({
    required this.api,
    required this.apiCallManager,
  });

  final API api;
  final APICallManager apiCallManager;

  @override
  Future<ReportSummaryModel> getSummary(ReportSummaryParams params) {
    return apiCallManager.callForBodyValue(
      apiMethod: () => api.get(
        ApiRequest(
          url: ApiEndpoints.reportsSummary,
          params: params.toQuery(),
        ),
      ),
      fromBody: ReportSummaryModel.fromJson,
    );
  }
}
