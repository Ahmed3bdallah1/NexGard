import 'package:NexGard/config/api_path.dart';
import 'package:NexGard/core/service/webservice/dio_helper.dart';
import 'package:NexGard/features/home/domain/entities/service_entity.dart';

abstract class ServicesDataSource {
  Future<List<ServiceEntity>> getServices();
}

class ServicesDataSourceImp implements ServicesDataSource {
  final ApiService apiService;

  ServicesDataSourceImp({required this.apiService});

  @override
  Future<List<ServiceEntity>> getServices() async {
    final res = await apiService.get<List>(
      url: ApiPath.services,
      returnDataOnly: true,
    );
    return res
        .map((e) => ServiceEntity.fromJson(Map<String, dynamic>.from(e)))
        .where((service) => service.isActive)
        .toList().reversed.toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }
}
