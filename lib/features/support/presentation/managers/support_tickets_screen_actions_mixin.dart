import 'package:NexGard/features/support/presentation/view/support_ticket_chat_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin SupportTicketsScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();

  void openNewTicket() {
    Get.to(() => const SupportTicketChatScreen());
  }

  void openTicket(String conversationId, {String? status}) {
    Get.to(
      () => SupportTicketChatScreen(
        conversationId: conversationId,
        status: status,
      ),
    );
  }
}
