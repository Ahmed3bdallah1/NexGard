import 'package:NexGard/features/products/domain/entities/pagination_entity.dart';

import 'support_conversation_entity.dart';

class SupportConversationsPageEntity {
  const SupportConversationsPageEntity({
    required this.conversations,
    required this.pagination,
  });

  final List<SupportConversationEntity> conversations;
  final PaginationEntity pagination;

  factory SupportConversationsPageEntity.fromJson(Map<String, dynamic> json) {
    return SupportConversationsPageEntity(
      conversations: (json['data'] as List? ?? [])
          .map(
            (e) => SupportConversationEntity.fromJson(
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
        'data': conversations.map((e) => e.toJson()).toList(),
        'pagination': pagination.toJson(),
      };
}
