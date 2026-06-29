import 'package:fpdart/fpdart.dart';
import 'package:NexGard/features/home/domain/entities/service_entity.dart';
import 'package:NexGard/features/home/domain/repositories/services_repo.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';

class FetchServicesUseCase extends UseCaseNoParam<List<ServiceEntity>> {
  final ServicesRepo repo;

  FetchServicesUseCase({required this.repo});

  @override
  Future<Either<Failure, List<ServiceEntity>>> call() {
    return repo.getServices();
  }
}
