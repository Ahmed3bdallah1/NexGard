import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../models/user_model.dart';
import '../../domain/repositories/profile_repo.dart';
import '../data_source/profile_data_source.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ProfileDataSource dataSource;

  ProfileRepoImpl(this.dataSource);

  @override
  Future<Either<Failure, UserModel>> getProfile() async {
    try {
      final res = await dataSource.getProfile();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserModel>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    try {
      final res = await dataSource.updateProfile(data);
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
