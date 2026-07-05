import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/create_support_conversation_result_entity.dart';
import '../../domain/entities/send_support_message_input.dart';
import '../../domain/entities/support_conversations_page_entity.dart';
import '../../domain/entities/support_message_entity.dart';
import '../../domain/entities/support_messages_page_entity.dart';

abstract class SupportDataSource {
  Future<SupportConversationsPageEntity> getConversations({
    required int page,
    required int limit,
  });

  Future<CreateSupportConversationResultEntity> createConversation(
    String message,
  );

  Future<SupportMessagesPageEntity> getMessages({
    required String conversationId,
    required int page,
    required int limit,
  });

  Future<SupportMessageEntity> sendMessage(SendSupportMessageInput input);
}

class SupportDataSourceImpl implements SupportDataSource {
  SupportDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<SupportConversationsPageEntity> getConversations({
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.supportConversations,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return SupportConversationsPageEntity.fromJson(
      Map<String, dynamic>.from(res),
    );
  }

  @override
  Future<CreateSupportConversationResultEntity> createConversation(
    String message,
  ) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.supportConversations,
      requestBody: {'message': message},
      returnDataOnly: true,
    );
    return CreateSupportConversationResultEntity.fromJson(
      Map<String, dynamic>.from(res),
    );
  }

  @override
  Future<SupportMessagesPageEntity> getMessages({
    required String conversationId,
    required int page,
    required int limit,
  }) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.supportConversationMessages(conversationId),
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return SupportMessagesPageEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<SupportMessageEntity> sendMessage(
    SendSupportMessageInput input,
  ) async {
    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.supportConversationMessages(input.conversationId),
      requestBody: input.toBody(),
      returnDataOnly: true,
    );
    return SupportMessageEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
