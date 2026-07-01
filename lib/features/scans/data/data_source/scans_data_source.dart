import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/complete_scan_input.dart';
import '../../domain/entities/scan_complete_entity.dart';
import '../../domain/entities/scan_history_page_entity.dart';
import '../../domain/entities/scan_validate_entity.dart';

abstract class ScansDataSource {
  Future<ScanValidateEntity> validateScan(String code);

  Future<ScanCompleteEntity> completeScan(CompleteScanInput input);

  Future<ScanHistoryPageEntity> getScanHistory({
    required int page,
    required int limit,
  });
}

class ScansDataSourceImpl implements ScansDataSource {
  ScansDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<ScanValidateEntity> validateScan(String code) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.scansValidate,
      requestBody: {'code': code},
      returnDataOnly: true,
    );
    return ScanValidateEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<ScanCompleteEntity> completeScan(CompleteScanInput input) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.scansComplete,
      requestBody: input.toBody(),
      returnDataOnly: true,
    );
    return ScanCompleteEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<ScanHistoryPageEntity> getScanHistory({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.scansHistory,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return ScanHistoryPageEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
