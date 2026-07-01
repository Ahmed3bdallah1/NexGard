import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/clinics_page_entity.dart';
import '../../domain/entities/doctors_page_entity.dart';
import '../../domain/repositories/clinics_repo.dart';
import '../data_source/clinics_data_source.dart';

class ClinicsRepoImpl implements ClinicsRepo {
  ClinicsRepoImpl(this.dataSource);

  final ClinicsDataSource dataSource;

  @override
  Future<Either<Failure, ClinicsPageEntity>> getClinics({
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final res = await dataSource.getClinics(page: page, limit: limit);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, DoctorsPageEntity>> getDoctors({
    required String clinicId,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final res = await dataSource.getDoctors(
        clinicId: clinicId,
        page: page,
        limit: limit,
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
