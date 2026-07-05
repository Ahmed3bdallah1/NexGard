import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../entities/create_support_conversation_result_entity.dart';
import '../entities/fetch_support_conversations_params.dart';
import '../entities/fetch_support_messages_params.dart';
import '../entities/send_support_message_input.dart';
import '../entities/support_conversations_page_entity.dart';
import '../entities/support_message_entity.dart';
import '../entities/support_messages_page_entity.dart';

abstract class SupportRepo {
  Future<Either<Failure, SupportConversationsPageEntity>> getConversations(
    FetchSupportConversationsParams params,
  );

  Future<Either<Failure, CreateSupportConversationResultEntity>>
      createConversation(String message);

  Future<Either<Failure, SupportMessagesPageEntity>> getMessages(
    FetchSupportMessagesParams params,
  );

  Future<Either<Failure, SupportMessageEntity>> sendMessage(
    SendSupportMessageInput input,
  );
}
