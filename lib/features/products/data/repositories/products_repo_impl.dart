import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/fetch_products_params.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/products_page_entity.dart';
import '../../domain/repositories/products_repo.dart';
import '../data_source/products_data_source.dart';

class ProductsRepoImpl implements ProductsRepo {
  ProductsRepoImpl(this.dataSource);

  final ProductsDataSource dataSource;

  @override
  Future<Either<Failure, ProductsPageEntity>> getProducts(
    FetchProductsParams params,
  ) async {
    try {
      final res = await dataSource.getProducts(
        page: params.page,
        limit: params.limit,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductDetail(
    String productId,
  ) async {
    try {
      final res = await dataSource.getProductDetail(productId);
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
