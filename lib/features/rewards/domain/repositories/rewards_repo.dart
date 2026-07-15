import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/confirm_redeem_input.dart';
import '../entities/confirm_redeem_result_entity.dart';
import '../entities/fetch_rewards_params.dart';
import '../entities/redeem_reward_input.dart';
import '../entities/redeem_reward_result_entity.dart';
import '../entities/rewards_page_entity.dart';

abstract class RewardsRepo {
  Future<Either<Failure, RewardsPageEntity>> getRewards(
    FetchRewardsParams params,
  );

  Future<Either<Failure, RedeemRewardResultEntity>> redeemReward(
    RedeemRewardInput input,
  );

  Future<Either<Failure, ConfirmRedeemResultEntity>> confirmRedeem(
    ConfirmRedeemInput input,
  );
}
