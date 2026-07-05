import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/points_transactions_page_entity.dart';
import '../../domain/entities/points_wallet_entity.dart';

abstract class PointsDataSource {
  Future<PointsWalletEntity> getWallet();

  Future<PointsTransactionsPageEntity> getTransactions({
    required int page,
    required int limit,
    String? type,
    String order = 'desc',
  });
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

  @override
  Future<PointsTransactionsPageEntity> getTransactions({
    required int page,
    required int limit,
    String? type,
    String order = 'desc',
  }) async {
    final query = <String, dynamic>{
      'page': page,
      'limit': limit,
      'order': order,
    };
    if (type != null && type.trim().isNotEmpty) {
      query['type'] = type;
    }

    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.pointsTransactionHistory,
      queryParameters: query,
      returnDataOnly: false,
    );
    return PointsTransactionsPageEntity.fromJson(
      Map<String, dynamic>.from(res),
    );
  }
}
