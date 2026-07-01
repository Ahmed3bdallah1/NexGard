import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'store_entity.dart';

class StoresPageEntity {
  const StoresPageEntity({
    required this.stores,
    required this.pagination,
  });

  final List<StoreEntity> stores;
  final PaginationEntity pagination;

  factory StoresPageEntity.fromJson(Map<String, dynamic> json) {
    return StoresPageEntity(
      stores: (json['data'] as List? ?? [])
          .map((e) => StoreEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': stores.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
