import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/domain/entities/support_conversation_entity.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/presentation/managers/support_ticket_chat_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/managers/support_tickets_provider.dart';
import 'package:NexGard/features/support/presentation/view/widgets/support_chat_input_bar.dart';
import 'package:NexGard/features/support/presentation/view/widgets/support_message_bubble.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class SupportTicketChatScreen extends ConsumerStatefulWidget {
  const SupportTicketChatScreen({
    super.key,
    this.conversationId,
    this.status,
  });

  final String? conversationId;
  final String? status;

  @override
  ConsumerState<SupportTicketChatScreen> createState() =>
      _SupportTicketChatScreenState();
}

class _SupportTicketChatScreenState extends ConsumerState<SupportTicketChatScreen>
    with SupportTicketChatScreenActionsMixin<SupportTicketChatScreen> {
  late final FormGroup _formGroup;
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);
  final ValueNotifier<bool> _isBootstrapping = ValueNotifier(true);
  late final ValueNotifier<String?> _activeConversationId;
  late final ValueNotifier<String?> _activeStatus;

  @override
  String? get conversationId =>
      _activeConversationId.value ?? widget.conversationId;

  String? get _currentStatus => _activeStatus.value ?? widget.status;

  bool get _isClosed =>
      SupportConversationEntity.isClosedStatus(_currentStatus);

  @override
  void initState() {
    super.initState();
    _activeConversationId = ValueNotifier(widget.conversationId);
    _activeStatus = ValueNotifier(widget.status);
    _formGroup = FormGroup({
      'message': FormControl<String>(),
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bootstrapActiveConversation(
        initialConversationId: widget.conversationId,
        initialStatus: widget.status,
        activeConversationId: _activeConversationId,
        activeStatus: _activeStatus,
        isBootstrapping: _isBootstrapping,
      );
    });
  }

  @override
  void dispose() {
    _isSubmitting.dispose();
    _isBootstrapping.dispose();
    _activeConversationId.dispose();
    _activeStatus.dispose();
    _formGroup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ReactiveForm(
          formGroup: _formGroup,
          child: Column(
            children: [
              ProductsScreenHeader(
                title: 'Support Tickets',
                onBack: onBack,
              ),
              const Gap(16),
              Expanded(
                child: ValueListenableBuilder<bool>(
                  valueListenable: _isBootstrapping,
                  builder: (context, bootstrapping, _) {
                    if (bootstrapping) {
                      return const _SupportMessagesShimmer();
                    }

                    return ValueListenableBuilder<String?>(
                      valueListenable: _activeConversationId,
                      builder: (context, activeId, _) {
                        final currentId = activeId ?? widget.conversationId;
                        if (currentId == null || currentId.isEmpty) {
                          return Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                'Describe your issue and send your first message.'
                                    .tr,
                                textAlign: TextAlign.center,
                                style: AppFont.font14W500Grey2.copyWith(
                                  color: Colors.white.withAlpha(179),
                                ),
                              ),
                            ),
                          );
                        }

                        final messagesAsync =
                            ref.watch(supportMessagesProvider(currentId));

                        return messagesAsync.customWhen(
                          ref: ref,
                          refreshable:
                              supportMessagesProvider(currentId).future,
                          loading: () => const _SupportMessagesShimmer(),
                          data: (page) {
                            final visibleMessages = page.messages
                                .where((message) => !message.isInternal)
                                .toList()
                                .reversed
                                .toList();

                            if (visibleMessages.isEmpty) {
                              return Center(
                                child: Text(
                                  'No messages yet'.tr,
                                  style: AppFont.font14W500Grey2.copyWith(
                                    color: Colors.white.withAlpha(179),
                                  ),
                                ),
                              );
                            }

                            return RefreshIndicator(
                              color: AppColor.primary,
                              backgroundColor: const Color(0xFF1A2B4A),
                              onRefresh: () async {
                                ref.invalidate(
                                  supportMessagesProvider(currentId),
                                );
                                await ref.read(
                                  supportMessagesProvider(currentId).future,
                                );
                              },
                              child: ListView.separated(
                                physics:
                                    const AlwaysScrollableScrollPhysics(),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                itemCount: visibleMessages.length,
                                separatorBuilder: (_, __) => const Gap(12),
                                itemBuilder: (context, index) {
                                  return SupportMessageBubble(
                                    message: visibleMessages[index],
                                  );
                                },
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: _isBootstrapping,
                builder: (context, bootstrapping, _) {
                  if (bootstrapping) return const SizedBox.shrink();

                  return ValueListenableBuilder<String?>(
                    valueListenable: _activeStatus,
                    builder: (context, status, _) {
                      if (_isClosed) return const SizedBox.shrink();

                      return ValueListenableBuilder<bool>(
                        valueListenable: _isSubmitting,
                        builder: (context, isSubmitting, _) {
                          return SupportChatInputBar(
                            formControlName: 'message',
                            isSubmitting: isSubmitting,
                            onSend: () => onSendMessage(
                              formGroup: _formGroup,
                              isSubmitting: _isSubmitting,
                              activeConversationId: _activeConversationId,
                              activeStatus: _activeStatus,
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SupportMessagesShimmer extends StatelessWidget {
  const _SupportMessagesShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: 4,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (_, index) => Align(
        alignment: index.isEven
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: const ShimmerEffect(
          enable: true,
          child: SizedBox(
            width: 220,
            height: 64,
          ),
        ),
      ),
    );
  }
}
