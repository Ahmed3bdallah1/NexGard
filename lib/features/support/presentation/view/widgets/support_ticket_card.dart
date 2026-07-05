import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/domain/entities/support_conversation_entity.dart';
import 'package:NexGard/helper/format_date.dart';
import 'package:NexGard/features/support/presentation/view/widgets/support_ticket_status_chip.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SupportTicketCard extends StatelessWidget {
  const SupportTicketCard({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  final SupportConversationEntity conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final displayDate = conversation.lastMessageAt ?? conversation.createdAt;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B4A).withAlpha(179),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withAlpha(15)),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColor.primary.withAlpha(38),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.support_agent_rounded,
                  color: AppColor.primary,
                  size: 24,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Support ticket'.tr,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (displayDate.isNotEmpty) ...[
                      const Gap(4),
                      Text(
                        FormatDate.call(displayDate, addJm: true),
                        style: AppFont.font12w500Grey2.copyWith(
                          color: const Color(0xFF9098B4),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SupportTicketStatusChip(status: conversation.status),
            ],
          ),
        ),
      ),
    );
  }
}
