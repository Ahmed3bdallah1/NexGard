import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/fetch_points_transactions_params.dart';
import '../entities/points_transactions_page_entity.dart';
import '../entities/points_wallet_entity.dart';

abstract class PointsRepo {
  Future<Either<Failure, PointsWalletEntity>> getWallet();

  Future<Either<Failure, PointsTransactionsPageEntity>> getTransactions(
    FetchPointsTransactionsParams params,
  );
}
