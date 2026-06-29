import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../../../../models/user_model.dart';
import '../repositories/profile_repo.dart';

class GetProfileUseCase extends UseCaseNoParam<UserModel> {
  final ProfileRepo repo;

  GetProfileUseCase(this.repo);

  @override
  Future<Either<Failure, UserModel>> call() => repo.getProfile();
}

class UpdateProfileUseCase
    extends UseCaseParam<UserModel, Map<String, dynamic>> {
  final ProfileRepo repo;

  UpdateProfileUseCase(this.repo);

  @override
  Future<Either<Failure, UserModel>> call(Map<String, dynamic> param) {
    return repo.updateProfile(param);
  }
}
