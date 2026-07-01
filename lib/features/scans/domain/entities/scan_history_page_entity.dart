import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'scan_history_item_entity.dart';

class ScanHistoryPageEntity {
  const ScanHistoryPageEntity({
    required this.items,
    required this.pagination,
  });

  final List<ScanHistoryItemEntity> items;
  final PaginationEntity pagination;

  factory ScanHistoryPageEntity.fromJson(Map<String, dynamic> json) {
    return ScanHistoryPageEntity(
      items: (json['data'] as List? ?? [])
          .map(
            (e) => ScanHistoryItemEntity.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
      pagination: PaginationEntity.fromJson(
        json['pagination'] as Map<String, dynamic>?,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': items.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
