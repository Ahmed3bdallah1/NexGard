import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/points_wallet_entity.dart';

abstract class PointsRepo {
  Future<Either<Failure, PointsWalletEntity>> getWallet();
}
