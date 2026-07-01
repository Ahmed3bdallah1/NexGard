import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/domain/entities/help_message_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HelpCenterDateSeparator extends StatelessWidget {
  const HelpCenterDateSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2B4A).withAlpha(204),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          kHelpCenterDateKey.tr,
          style: AppFont.font12w500Grey2.copyWith(
            color: Colors.white.withAlpha(204),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class HelpCenterMessageBubble extends StatelessWidget {
  const HelpCenterMessageBubble({
    super.key,
    required this.message,
  });

  final HelpMessageEntity message;

  bool get isUser => message.sender == HelpMessageSender.user;

  @override
  Widget build(BuildContext context) {
    final alignment =
        isUser ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart;

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
          decoration: BoxDecoration(
            color: isUser ? AppColor.primary : const Color(0xFF1A2B4A),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isUser ? 16 : 4),
              bottomRight: Radius.circular(isUser ? 4 : 16),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  message.textKey.tr,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    height: 1.35,
                  ),
                ),
              ),
              const Gap(6),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    message.timeKey.tr,
                    style: AppFont.font10w400White.copyWith(
                      color: Colors.white.withAlpha(179),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (message.showReadReceipt) ...[
                    const Gap(4),
                    Icon(
                      Icons.done_all_rounded,
                      size: 14,
                      color: Colors.white.withAlpha(204),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HelpCenterInputBar extends StatelessWidget {
  const HelpCenterInputBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, bottomInset + 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1528).withAlpha(230),
        border: Border(
          top: BorderSide(color: Colors.white.withAlpha(20)),
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF1A2B4A),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Type a message'.tr,
                style: AppFont.font14W500Grey2.copyWith(
                  color: const Color(0xFF9098B4),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Icon(
              Icons.send_rounded,
              color: AppColor.primary,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}
