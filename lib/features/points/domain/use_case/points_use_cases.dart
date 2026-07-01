import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/points_wallet_entity.dart';
import '../repositories/points_repo.dart';

class FetchPointsWalletUseCase extends UseCaseNoParam<PointsWalletEntity> {
  FetchPointsWalletUseCase(this.repo);

  final PointsRepo repo;

  @override
  Future<Either<Failure, PointsWalletEntity>> call() => repo.getWallet();
}
