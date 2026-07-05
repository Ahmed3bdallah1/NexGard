import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'points_transaction_entity.dart';

class PointsTransactionsPageEntity {
  const PointsTransactionsPageEntity({
    required this.transactions,
    required this.pagination,
  });

  final List<PointsTransactionEntity> transactions;
  final PaginationEntity pagination;

  factory PointsTransactionsPageEntity.fromJson(Map<String, dynamic> json) {
    return PointsTransactionsPageEntity(
      transactions: (json['data'] as List? ?? [])
          .map(
            (e) => PointsTransactionEntity.fromJson(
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
        'data': transactions.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
