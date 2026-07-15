import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/confirm_redeem_input.dart';
import '../../domain/entities/confirm_redeem_result_entity.dart';
import '../../domain/entities/fetch_rewards_params.dart';
import '../../domain/entities/redeem_reward_input.dart';
import '../../domain/entities/redeem_reward_result_entity.dart';
import '../../domain/entities/rewards_page_entity.dart';
import '../../domain/repositories/rewards_repo.dart';
import '../data_source/rewards_data_source.dart';

class RewardsRepoImpl implements RewardsRepo {
  RewardsRepoImpl(this.dataSource);

  final RewardsDataSource dataSource;

  @override
  Future<Either<Failure, RewardsPageEntity>> getRewards(
    FetchRewardsParams params,
  ) async {
    try {
      final res = await dataSource.getRewards(
        page: params.page,
        limit: params.limit,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, RedeemRewardResultEntity>> redeemReward(
    RedeemRewardInput input,
  ) async {
    try {
      final res = await dataSource.redeemReward(input);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, ConfirmRedeemResultEntity>> confirmRedeem(
    ConfirmRedeemInput input,
  ) async {
    try {
      final res = await dataSource.confirmRedeem(input);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
