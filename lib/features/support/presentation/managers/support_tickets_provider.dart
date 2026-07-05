import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/fetch_support_conversations_params.dart';
import '../../domain/entities/fetch_support_messages_params.dart';
import '../../domain/use_case/support_use_cases.dart';

final supportConversationsProvider =
    FutureProvider.autoDispose((ref) async {
  final result = await getIt<FetchSupportConversationsUseCase>().call(
    const FetchSupportConversationsParams(),
  );
  return result.fold((l) => throw l, (r) => r);
});

final supportMessagesProvider = FutureProvider.autoDispose
    .family((ref, String conversationId) async {
  final result = await getIt<FetchSupportMessagesUseCase>().call(
    FetchSupportMessagesParams(conversationId: conversationId),
  );
  return result.fold((l) => throw l, (r) => r);
});
