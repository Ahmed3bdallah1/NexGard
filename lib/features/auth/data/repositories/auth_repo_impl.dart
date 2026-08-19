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
  Future<Either<Failure, UserAuthResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final res = await dataSource.login(email: email, password: password);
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
  Future<Either<Failure, UserAuthResponseModel>> verifyOtp({
    required String identifier,
    required String code,
    required String purpose,
  }) async {
    try {
      final res = await dataSource.verifyOtp(
        identifier: identifier,
        code: code,
        purpose: purpose,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> resendOtp({
    required String identifier,
    required String purpose,
  }) async {
    try {
      await dataSource.resendOtp(identifier: identifier, purpose: purpose);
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
  Future<Either<Failure, void>> forgotPassword({
    required String identifier,
  }) async {
    try {
      await dataSource.forgotPassword(identifier: identifier);
      return const Right(null);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, String?>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  }) async {
    try {
      final message = await dataSource.resetPassword(
        identifier: identifier,
        code: code,
        newPassword: newPassword,
      );
      return Right(message);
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
