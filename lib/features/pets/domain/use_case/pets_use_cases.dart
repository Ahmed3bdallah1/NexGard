import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/create_pet_input.dart';
import '../entities/pets_page_entity.dart';
import '../entities/pet_entity.dart';
import '../entities/pet_types_entity.dart';
import '../repositories/pets_repo.dart';

class FetchPetTypesUseCase extends UseCaseNoParam<PetTypesEntity> {
  FetchPetTypesUseCase(this.repo);

  final PetsRepo repo;

  @override
  Future<Either<Failure, PetTypesEntity>> call() => repo.getPetTypes();
}

class FetchPetsUseCase extends UseCaseNoParam<PetsPageEntity> {
  FetchPetsUseCase(this.repo);

  final PetsRepo repo;

  @override
  Future<Either<Failure, PetsPageEntity>> call() {
    return repo.getPets();
  }
}

class CreatePetUseCase extends UseCaseParam<PetEntity, CreatePetInput> {
  CreatePetUseCase(this.repo);

  final PetsRepo repo;

  @override
  Future<Either<Failure, PetEntity>> call(CreatePetInput param) {
    return repo.createPet(param);
  }
}
