import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/confirm_redeem_input.dart';
import '../../domain/entities/confirm_redeem_result_entity.dart';
import '../../domain/entities/redeem_reward_input.dart';
import '../../domain/entities/redeem_reward_result_entity.dart';
import '../../domain/entities/rewards_page_entity.dart';

abstract class RewardsDataSource {
  Future<RewardsPageEntity> getRewards({
    required int page,
    required int limit,
  });

  Future<RedeemRewardResultEntity> redeemReward(RedeemRewardInput input);

  Future<ConfirmRedeemResultEntity> confirmRedeem(ConfirmRedeemInput input);
}

class RewardsDataSourceImpl implements RewardsDataSource {
  RewardsDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<RewardsPageEntity> getRewards({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.rewards,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return RewardsPageEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<RedeemRewardResultEntity> redeemReward(RedeemRewardInput input) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.rewardRedeem(input.rewardId),
      requestBody: input.toBody(),
      returnDataOnly: true,
    );
    return RedeemRewardResultEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<ConfirmRedeemResultEntity> confirmRedeem(
    ConfirmRedeemInput input,
  ) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.rewardRedeemConfirm(input.rewardId),
      requestBody: input.toBody(),
      returnDataOnly: true,
    );
    return ConfirmRedeemResultEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
