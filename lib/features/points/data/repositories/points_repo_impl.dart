import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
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

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
