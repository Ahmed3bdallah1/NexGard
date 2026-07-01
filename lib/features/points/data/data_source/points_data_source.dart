import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/points_wallet_entity.dart';

abstract class PointsDataSource {
  Future<PointsWalletEntity> getWallet();
}

class PointsDataSourceImpl implements PointsDataSource {
  PointsDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<PointsWalletEntity> getWallet() async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.pointsWallet,
      returnDataOnly: true,
    );
    return PointsWalletEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
