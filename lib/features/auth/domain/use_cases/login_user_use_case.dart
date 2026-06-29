import 'package:fpdart/fpdart.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/use_cases/use_case.dart';
import '../../../../../models/user_model.dart';
import '../repositories/auth_repo.dart';

class RequestLoginOtpUseCase extends UseCaseParam<void, String> {
  final AuthRepo authRepo;

  RequestLoginOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, void>> call(String phone) {
    return authRepo.requestLoginOtp(phone);
  }
}

class VerifyLoginOtpUseCase
    extends UseCaseParam<UserAuthResponseModel, Map<String, String>> {
  final AuthRepo authRepo;

  VerifyLoginOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, UserAuthResponseModel>> call(
      Map<String, String> param) {
    return authRepo.verifyLoginOtp(
      phone: param['phone']!,
      code: param['code']!,
    );
  }
}

class VerifyRegistrationOtpUseCase
    extends UseCaseParam<UserAuthResponseModel, Map<String, String>> {
  final AuthRepo authRepo;

  VerifyRegistrationOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, UserAuthResponseModel>> call(
      Map<String, String> param) {
    return authRepo.verifyRegistrationOtp(
      userId: param['userId']!,
      code: param['code']!,
    );
  }
}

class ResendRegistrationOtpUseCase extends UseCaseParam<bool, String> {
  final AuthRepo authRepo;

  ResendRegistrationOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, bool>> call(String userId) {
    return authRepo.resendRegistrationOtp(userId);
  }
}

class LogOutUserUseCase extends UseCaseNoParam<bool> {
  final AuthRepo authRepo;

  LogOutUserUseCase(this.authRepo);

  @override
  Future<Either<Failure, bool>> call([void param]) {
    return authRepo.logOut();
  }
}

class DeleteAccountUseCase extends UseCaseNoParam<void> {
  final AuthRepo authRepo;

  DeleteAccountUseCase(this.authRepo);

  @override
  Future<Either<Failure, void>> call([void param]) {
    return authRepo.deleteAccount();
  }
}
