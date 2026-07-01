import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'pet_entity.dart';

class PetsPageEntity {
  const PetsPageEntity({
    required this.pets,
    required this.pagination,
  });

  final List<PetEntity> pets;
  final PaginationEntity pagination;

  factory PetsPageEntity.fromJson(Map<String, dynamic> json) {
    return PetsPageEntity(
      pets: (json['data'] as List? ?? [])
          .map((e) => PetEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': pets.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
