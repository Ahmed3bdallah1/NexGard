import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/create_pet_input.dart';
import '../entities/pet_entity.dart';
import '../entities/pet_types_entity.dart';
import '../entities/pets_page_entity.dart';

abstract class PetsRepo {
  Future<Either<Failure, PetTypesEntity>> getPetTypes();

  Future<Either<Failure, PetsPageEntity>> getPets({
    int page = 1,
    int limit = 50,
  });

  Future<Either<Failure, PetEntity>> createPet(CreatePetInput input);
}
