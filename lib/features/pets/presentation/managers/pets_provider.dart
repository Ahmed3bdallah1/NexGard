import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/pets_page_entity.dart';
import '../../domain/entities/pet_types_entity.dart';
import '../../domain/use_case/pets_use_cases.dart';

final petTypesProvider = FutureProvider.autoDispose<PetTypesEntity>((ref) async {
  final result = await getIt<FetchPetTypesUseCase>().call();
  return result.fold((failure) => throw failure, (data) => data);
});

final petsListProvider = FutureProvider.autoDispose<PetsPageEntity>((ref) async {
  final result = await getIt<FetchPetsUseCase>().call();
  return result.fold((failure) => throw failure, (data) => data);
});
