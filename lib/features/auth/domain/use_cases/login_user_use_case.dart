import 'package:fpdart/fpdart.dart';
import '../../../../../config/api_path.dart';
import '../../../../../core/errors/failure.dart';
import '../../../../../core/use_cases/use_case.dart';
import '../../../../../models/user_model.dart';
import '../repositories/auth_repo.dart';

class LoginUseCase
    extends UseCaseParam<UserAuthResponseModel, Map<String, String>> {
  final AuthRepo authRepo;

  LoginUseCase(this.authRepo);

  @override
  Future<Either<Failure, UserAuthResponseModel>> call(
      Map<String, String> param) {
    return authRepo.login(
      email: param['email']!,
      password: param['password']!,
    );
  }
}

class VerifyOtpUseCase
    extends UseCaseParam<UserAuthResponseModel, Map<String, String>> {
  final AuthRepo authRepo;

  VerifyOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, UserAuthResponseModel>> call(
      Map<String, String> param) {
    return authRepo.verifyOtp(
      identifier: param['identifier']!,
      code: param['code']!,
      purpose: param['purpose'] ?? AuthOtpPurpose.verifyAccount,
    );
  }
}

class ResendOtpUseCase extends UseCaseParam<bool, Map<String, String>> {
  final AuthRepo authRepo;

  ResendOtpUseCase(this.authRepo);

  @override
  Future<Either<Failure, bool>> call(Map<String, String> param) {
    return authRepo.resendOtp(
      identifier: param['identifier']!,
      purpose: param['purpose'] ?? AuthOtpPurpose.verifyAccount,
    );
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
