import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../models/user_model.dart';

abstract class ProfileRepo {
  Future<Either<Failure, UserModel>> getProfile();

  Future<Either<Failure, UserModel>> updateProfile(Map<String, dynamic> data);
}
