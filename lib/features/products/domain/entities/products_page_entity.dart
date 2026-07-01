import 'product_entity.dart';
import 'pagination_entity.dart';

class ProductsPageEntity {
  const ProductsPageEntity({
    required this.products,
    required this.pagination,
  });

  final List<ProductEntity> products;
  final PaginationEntity pagination;

  factory ProductsPageEntity.fromJson(Map<String, dynamic> json) {
    return ProductsPageEntity(
      products: (json['data'] as List? ?? [])
          .map((e) => ProductEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': products.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
