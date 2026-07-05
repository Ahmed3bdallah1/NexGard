import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/fetch_points_transactions_params.dart';
import '../../domain/entities/points_transactions_page_entity.dart';
import '../../domain/entities/points_wallet_entity.dart';
import '../../domain/repositories/points_repo.dart';
import '../data_source/points_data_source.dart';

class PointsRepoImpl implements PointsRepo {
  PointsRepoImpl(this.dataSource);

  final PointsDataSource dataSource;

  @override
  Future<Either<Failure, PointsWalletEntity>> getWallet() async {
    try {
      final res = await dataSource.getWallet();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, PointsTransactionsPageEntity>> getTransactions(
    FetchPointsTransactionsParams params,
  ) async {
    try {
      final res = await dataSource.getTransactions(
        page: params.page,
        limit: params.limit,
        type: params.type,
        order: params.order,
      );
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
