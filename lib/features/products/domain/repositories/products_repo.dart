import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/fetch_products_params.dart';
import '../entities/product_entity.dart';
import '../entities/products_page_entity.dart';

abstract class ProductsRepo {
  Future<Either<Failure, ProductsPageEntity>> getProducts(
    FetchProductsParams params,
  );

  Future<Either<Failure, ProductEntity>> getProductDetail(String productId);
}
