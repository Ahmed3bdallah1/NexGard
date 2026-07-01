import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/fetch_stores_params.dart';
import '../entities/stores_page_entity.dart';

abstract class StoresRepo {
  Future<Either<Failure, StoresPageEntity>> getStores(FetchStoresParams params);
}
