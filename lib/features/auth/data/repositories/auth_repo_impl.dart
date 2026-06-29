import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../models/user_model.dart';
import '../../domain/repositories/auth_repo.dart';
import '../data_sources/auth_data_source.dart';

class AuthRepoImpl extends AuthRepo {
  final AuthDataSource dataSource;

  AuthRepoImpl(this.dataSource);

  @override
  Future<Either<Failure, void>> requestLoginOtp(String phone) async {
    try {
      await dataSource.requestLoginOtp(phone);
      return const Right(null);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserAuthResponseModel>> verifyLoginOtp({
    required String phone,
    required String code,
  }) async {
    try {
      final res = await dataSource.verifyLoginOtp(phone: phone, code: code);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserAuthResponseModel>> register(
      Map<String, dynamic> data) async {
    try {
      final res = await dataSource.register(data);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserAuthResponseModel>> verifyRegistrationOtp({
    required String userId,
    required String code,
  }) async {
    try {
      final res = await dataSource.verifyRegistrationOtp(
        userId: userId,
        code: code,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> resendRegistrationOtp(String userId) async {
    try {
      await dataSource.resendRegistrationOtp(userId);
      return const Right(true);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserModel>> getMyProfile() async {
    try {
      final res = await dataSource.getMyProfile();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> logOut() async {
    try {
      final res = await dataSource.logOut();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      await dataSource.deleteAccount();
      return const Right(null);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, UserAuthResponseModel>> refreshToken(
      String refreshToken) async {
    try {
      final res = await dataSource.refreshToken(refreshToken);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) {
      return ServerFailure.fromDioError(e);
    }
    return GeneralError(e);
  }
}
