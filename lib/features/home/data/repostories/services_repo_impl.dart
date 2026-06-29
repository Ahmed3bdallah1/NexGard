import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:NexGard/features/home/data/data_source/services_data_source.dart';
import 'package:NexGard/features/home/domain/entities/service_entity.dart';
import 'package:NexGard/features/home/domain/repositories/services_repo.dart';

import '../../../../core/errors/failure.dart';

class ServicesRepoImpl implements ServicesRepo {
  final ServicesDataSource dataSource;

  ServicesRepoImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<ServiceEntity>>> getServices() async {
    try {
      final res = await dataSource.getServices();
      return Right(res);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(GeneralError(e));
    }
  }
}
