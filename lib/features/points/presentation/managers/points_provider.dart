import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_points_transactions_params.dart';
import '../../domain/entities/points_wallet_entity.dart';
import '../../domain/use_case/points_use_cases.dart';

final pointsWalletProvider =
    FutureProvider.autoDispose<PointsWalletEntity>((ref) async {
  final result = await getIt<FetchPointsWalletUseCase>().call();
  return result.fold((failure) => throw failure, (data) => data);
});

final pointsTransactionsProvider =
    FutureProvider.autoDispose((ref) async {
  final result = await getIt<FetchPointsTransactionsUseCase>().call(
    const FetchPointsTransactionsParams(),
  );
  return result.fold((failure) => throw failure, (data) => data);
});
