import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/clinics_page_entity.dart';
import '../../domain/entities/doctors_page_entity.dart';

abstract class ClinicsDataSource {
  Future<ClinicsPageEntity> getClinics({
    required int page,
    required int limit,
  });

  Future<DoctorsPageEntity> getDoctors({
    required String clinicId,
    int page = 1,
    int limit = 50,
  });
}

class ClinicsDataSourceImpl implements ClinicsDataSource {
  ClinicsDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<ClinicsPageEntity> getClinics({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.clinics,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return ClinicsPageEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<DoctorsPageEntity> getDoctors({
    required String clinicId,
    int page = 1,
    int limit = 50,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.doctors,
      queryParameters: {
        'clinicId': clinicId,
        'page': page,
        'limit': limit,
      },
      returnDataOnly: false,
    );
    return DoctorsPageEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
