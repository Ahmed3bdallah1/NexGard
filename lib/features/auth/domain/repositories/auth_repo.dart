import 'package:fpdart/fpdart.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../models/user_model.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserAuthResponseModel>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserAuthResponseModel>> register(
      Map<String, dynamic> data);

  Future<Either<Failure, UserAuthResponseModel>> verifyOtp({
    required String identifier,
    required String code,
    required String purpose,
  });

  Future<Either<Failure, bool>> resendOtp({
    required String identifier,
    required String purpose,
  });

  Future<Either<Failure, bool>> logOut();

  Future<Either<Failure, void>> deleteAccount();

  Future<Either<Failure, UserModel>> getMyProfile();

  Future<Either<Failure, void>> forgotPassword({required String identifier});

  Future<Either<Failure, String?>> resetPassword({
    required String identifier,
    required String code,
    required String newPassword,
  });
}
