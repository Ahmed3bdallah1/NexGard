import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_rewards_params.dart';
import '../../domain/entities/rewards_page_entity.dart';
import '../../domain/use_case/rewards_use_cases.dart';

final rewardsProvider =
    FutureProvider.autoDispose<RewardsPageEntity>((ref) async {
  final result = await getIt<FetchRewardsUseCase>().call(
    const FetchRewardsParams(),
  );
  return result.fold((failure) => throw failure, (data) => data);
});
