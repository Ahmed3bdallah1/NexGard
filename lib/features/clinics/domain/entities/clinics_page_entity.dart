import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'clinic_entity.dart';

class ClinicsPageEntity {
  const ClinicsPageEntity({
    required this.clinics,
    required this.pagination,
  });

  final List<ClinicEntity> clinics;
  final PaginationEntity pagination;

  factory ClinicsPageEntity.fromJson(Map<String, dynamic> json) {
    return ClinicsPageEntity(
      clinics: (json['data'] as List? ?? [])
          .map((e) => ClinicEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': clinics.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
