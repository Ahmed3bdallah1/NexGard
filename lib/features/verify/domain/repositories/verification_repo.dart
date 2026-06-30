import 'package:fpdart/fpdart.dart';

import '../../../../../core/errors/failure.dart';

abstract class VerificationRepo {
  String get title;

  String get type;

  String get sendTo;

  /// Email or phone used with POST auth/verify-otp and auth/resend-otp.
  String? get identifier => sendTo;

  String? get userId => identifier;

  Future<Either<Failure, bool>> verify(String code, {String? emailOrPhone});

  Future<Either<Failure, bool>> resend();

  Future<Either<Failure, bool>> send();
}
