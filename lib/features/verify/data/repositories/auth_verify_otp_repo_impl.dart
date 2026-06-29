import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../../core/errors/failure.dart';
import '../../domain/repositories/verification_repo.dart';
import '../data_sources/verification_data_source.dart';

/// Repo for resend OTP after registration (verify handled by AuthNotifier).
class AuthVerifyOtpRepoImpl extends VerificationRepo {
  final AuthVerifyOtpDataSource dataSource;
  @override
  final String sendTo;
  @override
  final String userId;

  AuthVerifyOtpRepoImpl({
    required this.dataSource,
    required this.sendTo,
    required this.userId,
  });

  @override
  Future<Either<Failure, bool>> verify(String code, {String? emailOrPhone}) async {
    throw UnimplementedError('Use AuthNotifier.verifyRegistrationOtp');
  }

  @override
  Future<Either<Failure, bool>> resend() async {
    try {
      await dataSource.resend(userId);
      return const Right(true);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(GeneralError(e));
    }
  }

  @override
  Future<Either<Failure, bool>> send() async => const Right(true);

  @override
  String get title => 'Verify OTP';

  @override
  String get type => 'your phone';
}
