import 'package:fpdart/fpdart.dart';
import 'package:NexGard/features/home/domain/entities/service_entity.dart';

import '../../../../core/errors/failure.dart';

abstract class ServicesRepo {
  Future<Either<Failure, List<ServiceEntity>>> getServices();
}
