import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/errors/failure.dart';
import '../../domain/entities/create_support_conversation_result_entity.dart';
import '../../domain/entities/fetch_support_conversations_params.dart';
import '../../domain/entities/fetch_support_messages_params.dart';
import '../../domain/entities/send_support_message_input.dart';
import '../../domain/entities/support_conversations_page_entity.dart';
import '../../domain/entities/support_message_entity.dart';
import '../../domain/entities/support_messages_page_entity.dart';
import '../../domain/repositories/support_repo.dart';
import '../data_source/support_data_source.dart';

class SupportRepoImpl implements SupportRepo {
  SupportRepoImpl(this.dataSource);

  final SupportDataSource dataSource;

  @override
  Future<Either<Failure, SupportConversationsPageEntity>> getConversations(
    FetchSupportConversationsParams params,
  ) async {
    try {
      final res = await dataSource.getConversations(
        page: params.page,
        limit: params.limit,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, CreateSupportConversationResultEntity>>
      createConversation(String message) async {
    try {
      final res = await dataSource.createConversation(message);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, SupportMessagesPageEntity>> getMessages(
    FetchSupportMessagesParams params,
  ) async {
    try {
      final res = await dataSource.getMessages(
        conversationId: params.conversationId,
        page: params.page,
        limit: params.limit,
      );
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  @override
  Future<Either<Failure, SupportMessageEntity>> sendMessage(
    SendSupportMessageInput input,
  ) async {
    try {
      final res = await dataSource.sendMessage(input);
      return Right(res);
    } catch (e) {
      return Left(_mapError(e));
    }
  }

  Failure _mapError(Object e) {
    if (e is DioException) return ServerFailure.fromDioError(e);
    return GeneralError(e);
  }
}
