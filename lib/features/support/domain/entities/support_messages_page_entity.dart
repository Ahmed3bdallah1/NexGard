import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'support_message_entity.dart';

class SupportMessagesPageEntity {
  const SupportMessagesPageEntity({
    required this.messages,
    required this.pagination,
  });

  final List<SupportMessageEntity> messages;
  final PaginationEntity pagination;

  factory SupportMessagesPageEntity.fromJson(Map<String, dynamic> json) {
    return SupportMessagesPageEntity(
      messages: (json['data'] as List? ?? [])
          .map(
            (e) => SupportMessageEntity.fromJson(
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
        'data': messages.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
