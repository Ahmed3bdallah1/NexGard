import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/products_page_entity.dart';

abstract class ProductsDataSource {
  Future<ProductsPageEntity> getProducts({
    required int page,
    required int limit,
  });

  Future<ProductEntity> getProductDetail(String productId);
}

class ProductsDataSourceImpl implements ProductsDataSource {
  ProductsDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<ProductsPageEntity> getProducts({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.products,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return ProductsPageEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<ProductEntity> getProductDetail(String productId) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.productDetail(productId),
      returnDataOnly: true,
    );
    return ProductEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
