import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/fetch_stores_params.dart';
import '../entities/stores_page_entity.dart';
import '../repositories/stores_repo.dart';

class FetchStoresUseCase
    extends UseCaseParam<StoresPageEntity, FetchStoresParams> {
  FetchStoresUseCase(this.repo);

  final StoresRepo repo;

  @override
  Future<Either<Failure, StoresPageEntity>> call(FetchStoresParams param) {
    return repo.getStores(param);
  }
}
