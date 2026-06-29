import 'package:fpdart/fpdart.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../models/user_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, void>> requestLoginOtp(String phone);

  Future<Either<Failure, UserAuthResponseModel>> verifyLoginOtp({
    required String phone,
    required String code,
  });

  Future<Either<Failure, UserAuthResponseModel>> register(
      Map<String, dynamic> data);

  Future<Either<Failure, UserAuthResponseModel>> verifyRegistrationOtp({
    required String userId,
    required String code,
  });

  Future<Either<Failure, bool>> resendRegistrationOtp(String userId);

  Future<Either<Failure, bool>> logOut();

  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, UserModel>> getMyProfile();

  Future<Either<Failure, UserAuthResponseModel>> refreshToken(
      String refreshToken);
}
