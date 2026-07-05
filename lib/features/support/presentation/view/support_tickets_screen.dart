import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/support/presentation/managers/support_tickets_provider.dart';
import 'package:NexGard/features/support/presentation/managers/support_tickets_screen_actions_mixin.dart';
import 'package:NexGard/features/support/presentation/view/widgets/support_ticket_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SupportTicketsScreen extends ConsumerStatefulWidget {
  const SupportTicketsScreen({super.key});

  @override
  ConsumerState<SupportTicketsScreen> createState() =>
      _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends ConsumerState<SupportTicketsScreen>
    with SupportTicketsScreenActionsMixin<SupportTicketsScreen> {
  @override
  Widget build(BuildContext context) {
    final ticketsAsync = ref.watch(supportConversationsProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Support Tickets',
              onBack: onBack,
            ),
            Expanded(
              child: ticketsAsync.customWhen(
                ref: ref,
                refreshable: supportConversationsProvider.future,
                loading: () => const _SupportTicketsListShimmer(),
                data: (page) {
                  if (page.conversations.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'No support tickets yet'.tr,
                            textAlign: TextAlign.center,
                            style: AppFont.font14W500Grey2.copyWith(
                              color: Colors.white.withAlpha(179),
                            ),
                          ),
                          const Gap(20),
                          CustomFilledButton(
                            text: 'Start a conversation'.tr,
                            height: 54,
                            radius: 12,
                            isValid: true,
                            onPressed: openNewTicket,
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: const Color(0xFF1A2B4A),
                    onRefresh: () async {
                      ref.invalidate(supportConversationsProvider);
                      await ref.read(supportConversationsProvider.future);
                    },
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding:
                          EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
                      itemCount: page.conversations.length + 1,
                      separatorBuilder: (_, __) => const Gap(12),
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return CustomFilledButton(
                            text: 'New Ticket'.tr,
                            height: 48,
                            radius: 12,
                            isValid: true,
                            onPressed: openNewTicket,
                          );
                        }

                        final conversation = page.conversations[index - 1];
                        return SupportTicketCard(
                          conversation: conversation,
                          onTap: () => openTicket(
                            conversation.id,
                            status: conversation.status,
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SupportTicketsListShimmer extends StatelessWidget {
  const _SupportTicketsListShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      itemCount: 4,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (_, __) => const ShimmerEffect(
        enable: true,
        child: SizedBox(
          height: 76,
          width: double.infinity,
        ),
      ),
    );
  }
}
