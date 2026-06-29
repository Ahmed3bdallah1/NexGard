import 'package:fpdart/fpdart.dart';

import '../../../../../core/errors/failure.dart';
import '../../../verify/domain/repositories/verification_repo.dart';

/// Marker repo for login OTP step 2 (OTP already requested via auth/login).
class LoginOtpVerificationRepo extends VerificationRepo {
  LoginOtpVerificationRepo({required this.sendTo});

  @override
  final String sendTo;

  @override
  String get title => 'Verify login OTP';

  @override
  String get type => 'your phone';

  @override
  Future<Either<Failure, bool>> verify(String code, {String? emailOrPhone}) {
    throw UnimplementedError('Use AuthNotifier.verifyLoginOtp');
  }

  @override
  Future<Either<Failure, bool>> resend() {
    throw UnimplementedError('Use AuthNotifier.requestLoginOtp');
  }

  @override
  Future<Either<Failure, bool>> send() async => const Right(true);
}
