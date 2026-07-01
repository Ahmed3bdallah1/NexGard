import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/fetch_products_params.dart';
import '../entities/product_entity.dart';
import '../entities/products_page_entity.dart';
import '../repositories/products_repo.dart';

class FetchProductsUseCase
    extends UseCaseParam<ProductsPageEntity, FetchProductsParams> {
  FetchProductsUseCase(this.repo);

  final ProductsRepo repo;

  @override
  Future<Either<Failure, ProductsPageEntity>> call(
    FetchProductsParams param,
  ) {
    return repo.getProducts(param);
  }
}

class FetchProductDetailUseCase extends UseCaseParam<ProductEntity, String> {
  FetchProductDetailUseCase(this.repo);

  final ProductsRepo repo;

  @override
  Future<Either<Failure, ProductEntity>> call(String param) {
    return repo.getProductDetail(param);
  }
}
