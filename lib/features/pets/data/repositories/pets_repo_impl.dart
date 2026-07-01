import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/create_pet_input.dart';
import '../../domain/entities/pets_page_entity.dart';
import '../../domain/entities/pet_entity.dart';
import '../../domain/entities/pet_types_entity.dart';
import '../../domain/repositories/pets_repo.dart';
import '../data_source/pets_data_source.dart';

class PetsRepoImpl implements PetsRepo {
  PetsRepoImpl(this.dataSource);

  final PetsDataSource dataSource;

  @override
  Future<Either<Failure, PetTypesEntity>> getPetTypes() async {
    try {
      final res = await dataSource.getPetTypes();
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, PetsPageEntity>> getPets({
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final res = await dataSource.getPets(page: page, limit: limit);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, PetEntity>> createPet(CreatePetInput input) async {
    try {
      final res = await dataSource.createPet(
        input.body,
        imagePath: input.imagePath,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
