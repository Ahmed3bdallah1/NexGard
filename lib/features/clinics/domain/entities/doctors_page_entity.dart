import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'doctor_entity.dart';

class DoctorsPageEntity {
  const DoctorsPageEntity({
    required this.doctors,
    required this.pagination,
  });

  final List<DoctorEntity> doctors;
  final PaginationEntity pagination;

  factory DoctorsPageEntity.fromJson(Map<String, dynamic> json) {
    return DoctorsPageEntity(
      doctors: (json['data'] as List? ?? [])
          .map((e) => DoctorEntity.fromJson(Map<String, dynamic>.from(e)))
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': doctors.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
