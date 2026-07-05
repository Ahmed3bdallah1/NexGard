import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../../../core/use_cases/use_case.dart';
import '../entities/create_support_conversation_result_entity.dart';
import '../entities/fetch_support_conversations_params.dart';
import '../entities/fetch_support_messages_params.dart';
import '../entities/send_support_message_input.dart';
import '../entities/support_conversations_page_entity.dart';
import '../entities/support_message_entity.dart';
import '../entities/support_messages_page_entity.dart';
import '../repositories/support_repo.dart';

class FetchSupportConversationsUseCase
    extends UseCaseParam<SupportConversationsPageEntity,
        FetchSupportConversationsParams> {
  FetchSupportConversationsUseCase(this.repo);

  final SupportRepo repo;

  @override
  Future<Either<Failure, SupportConversationsPageEntity>> call(
    FetchSupportConversationsParams param,
  ) {
    return repo.getConversations(param);
  }
}

class CreateSupportConversationUseCase
    extends UseCaseParam<CreateSupportConversationResultEntity, String> {
  CreateSupportConversationUseCase(this.repo);

  final SupportRepo repo;

  @override
  Future<Either<Failure, CreateSupportConversationResultEntity>> call(
    String param,
  ) {
    return repo.createConversation(param);
  }
}

class FetchSupportMessagesUseCase
    extends UseCaseParam<SupportMessagesPageEntity, FetchSupportMessagesParams> {
  FetchSupportMessagesUseCase(this.repo);

  final SupportRepo repo;

  @override
  Future<Either<Failure, SupportMessagesPageEntity>> call(
    FetchSupportMessagesParams param,
  ) {
    return repo.getMessages(param);
  }
}

class SendSupportMessageUseCase
    extends UseCaseParam<SupportMessageEntity, SendSupportMessageInput> {
  SendSupportMessageUseCase(this.repo);

  final SupportRepo repo;

  @override
  Future<Either<Failure, SupportMessageEntity>> call(
    SendSupportMessageInput param,
  ) {
    return repo.sendMessage(param);
  }
}
