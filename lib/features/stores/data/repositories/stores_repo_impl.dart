import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/fetch_stores_params.dart';
import '../../domain/entities/stores_page_entity.dart';
import '../../domain/repositories/stores_repo.dart';
import '../data_source/stores_data_source.dart';

class StoresRepoImpl implements StoresRepo {
  StoresRepoImpl(this.dataSource);

  final StoresDataSource dataSource;

  @override
  Future<Either<Failure, StoresPageEntity>> getStores(
    FetchStoresParams params,
  ) async {
    try {
      final res = await dataSource.getStores(
        page: params.page,
        limit: params.limit,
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
