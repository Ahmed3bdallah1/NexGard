import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/stores_page_entity.dart';

abstract class StoresDataSource {
  Future<StoresPageEntity> getStores({
    required int page,
    required int limit,
  });
}

class StoresDataSourceImpl implements StoresDataSource {
  StoresDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<StoresPageEntity> getStores({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.stores,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return StoresPageEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
