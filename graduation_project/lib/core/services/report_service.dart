import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:dio/dio.dart';

class ReportService {
  final ApiService _apiService;

  ReportService(this._apiService);

  Future<Response> submitReport({
    required ReportableType reportableType,
    required String reportableTargetId,
    required String reason,
  }) async {
    return await _apiService.post(
      endPoint: ApiEndPoints.report,
      body: {
        'reportableType': reportableType.value,
        'reportableTargetId': reportableTargetId,
        'reason': reason,
      },
    );
  }
}
