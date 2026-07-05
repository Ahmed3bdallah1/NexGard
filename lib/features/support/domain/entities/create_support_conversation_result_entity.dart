import 'support_conversation_entity.dart';
import 'support_message_entity.dart';

class CreateSupportConversationResultEntity {
  const CreateSupportConversationResultEntity({
    required this.conversation,
    required this.message,
  });

  final SupportConversationEntity conversation;
  final SupportMessageEntity message;

  factory CreateSupportConversationResultEntity.fromJson(
    Map<String, dynamic> json,
  ) {
    return CreateSupportConversationResultEntity(
      conversation: SupportConversationEntity.fromJson(
        Map<String, dynamic>.from(json['conversation'] ?? {}),
      ),
      message: SupportMessageEntity.fromJson(
        Map<String, dynamic>.from(json['message'] ?? {}),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'conversation': conversation.toJson(),
        'message': message.toJson(),
      };
}
