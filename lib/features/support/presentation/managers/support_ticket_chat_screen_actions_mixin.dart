import 'package:NexGard/features/support/domain/entities/send_support_message_input.dart';
import 'package:NexGard/features/support/presentation/managers/support_tickets_provider.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../domain/use_case/support_use_cases.dart';

mixin SupportTicketChatScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  String? get conversationId;

  void onBack() => Get.back();

  /// Loads the first existing ticket (if any). When empty, leaves chat blank
  /// so the first sent message creates a new conversation.
  Future<void> bootstrapActiveConversation({
    required String? initialConversationId,
    required String? initialStatus,
    required ValueNotifier<String?> activeConversationId,
    required ValueNotifier<String?> activeStatus,
    required ValueNotifier<bool> isBootstrapping,
  }) async {
    if (initialConversationId != null && initialConversationId.isNotEmpty) {
      activeConversationId.value = initialConversationId;
      activeStatus.value = initialStatus;
      isBootstrapping.value = false;
      return;
    }

    isBootstrapping.value = true;
    try {
      final page = await ref.read(supportConversationsProvider.future);
      if (!mounted) return;

      if (page.conversations.isNotEmpty) {
        final first = page.conversations.first;
        activeConversationId.value = first.id;
        activeStatus.value = first.status;
      }
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      if (mounted) isBootstrapping.value = false;
    }
  }

  Future<void> onSendMessage({
    required FormGroup formGroup,
    required ValueNotifier<bool> isSubmitting,
    required ValueNotifier<String?> activeConversationId,
    required ValueNotifier<String?> activeStatus,
  }) async {
    final text = (formGroup.control('message').value as String?)?.trim() ?? '';
    if (text.isEmpty) return;

    isSubmitting.value = true;
    try {
      final currentId = activeConversationId.value ?? conversationId;
      if (currentId == null || currentId.isEmpty) {
        final result = await getIt<CreateSupportConversationUseCase>().call(text);
        result.fold(
          (failure) => throw failure,
          (data) {
            activeConversationId.value = data.conversation.id;
            activeStatus.value = data.conversation.status;
            formGroup.control('message').reset();
            ref.invalidate(supportConversationsProvider);
            ref.invalidate(supportMessagesProvider(data.conversation.id));
          },
        );
        return;
      }

      final result = await getIt<SendSupportMessageUseCase>().call(
        SendSupportMessageInput(
          conversationId: currentId,
          message: text,
        ),
      );
      result.fold(
        (failure) => throw failure,
        (_) {
          formGroup.control('message').reset();
          ref.invalidate(supportConversationsProvider);
          ref.invalidate(supportMessagesProvider(currentId));
        },
      );
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      isSubmitting.value = false;
    }
  }
}
