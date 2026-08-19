import 'package:fpdart/fpdart.dart';

import '../../../../../core/errors/failure.dart';
import '../../../../../core/use_cases/use_case.dart';
import '../repositories/auth_repo.dart';

class ForgotPasswordUseCase extends UseCaseParam<void, String> {
  ForgotPasswordUseCase(this.authRepo);

  final AuthRepo authRepo;

  @override
  Future<Either<Failure, void>> call(String param) {
    return authRepo.forgotPassword(identifier: param);
  }
}

class ResetPasswordUseCase
    extends UseCaseParam<String?, Map<String, String>> {
  ResetPasswordUseCase(this.authRepo);

  final AuthRepo authRepo;

  @override
  Future<Either<Failure, String?>> call(Map<String, String> param) {
    return authRepo.resetPassword(
      identifier: param['identifier']!,
      code: param['code']!,
      newPassword: param['newPassword']!,
    );
  }
}
