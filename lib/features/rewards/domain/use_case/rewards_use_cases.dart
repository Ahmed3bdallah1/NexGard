import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/confirm_redeem_input.dart';
import '../entities/confirm_redeem_result_entity.dart';
import '../entities/fetch_rewards_params.dart';
import '../entities/redeem_reward_input.dart';
import '../entities/redeem_reward_result_entity.dart';
import '../entities/rewards_page_entity.dart';
import '../repositories/rewards_repo.dart';

class FetchRewardsUseCase
    extends UseCaseParam<RewardsPageEntity, FetchRewardsParams> {
  FetchRewardsUseCase(this.repo);

  final RewardsRepo repo;

  @override
  Future<Either<Failure, RewardsPageEntity>> call(FetchRewardsParams param) {
    return repo.getRewards(param);
  }
}

class RedeemRewardUseCase
    extends UseCaseParam<RedeemRewardResultEntity, RedeemRewardInput> {
  RedeemRewardUseCase(this.repo);

  final RewardsRepo repo;

  @override
  Future<Either<Failure, RedeemRewardResultEntity>> call(
    RedeemRewardInput param,
  ) {
    return repo.redeemReward(param);
  }
}

class ConfirmRedeemUseCase
    extends UseCaseParam<ConfirmRedeemResultEntity, ConfirmRedeemInput> {
  ConfirmRedeemUseCase(this.repo);

  final RewardsRepo repo;

  @override
  Future<Either<Failure, ConfirmRedeemResultEntity>> call(
    ConfirmRedeemInput param,
  ) {
    return repo.confirmRedeem(param);
  }
}
