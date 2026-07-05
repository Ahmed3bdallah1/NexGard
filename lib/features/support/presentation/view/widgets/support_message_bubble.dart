import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/domain/entities/support_message_entity.dart';
import 'package:NexGard/helper/format_date.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class SupportMessageBubble extends StatelessWidget {
  const SupportMessageBubble({
    super.key,
    required this.message,
  });

  final SupportMessageEntity message;

  bool get isUser => !message.isFromSupport;

  @override
  Widget build(BuildContext context) {
    final alignment = isUser
        ? AlignmentDirectional.centerStart
        : AlignmentDirectional.centerEnd;

    return Align(
      alignment: alignment,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minWidth: 100,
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
                  message.message,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    height: 1.35,
                  ),
                ),
              ),
              const Gap(6),
              Text(
                _formatTime(message.createdAt),
                style: AppFont.font10w400White.copyWith(
                  color: Colors.white.withAlpha(179),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(String value) {
    if (value.isEmpty) return '';
    try {
      final date = DateTime.parse(value).toLocal();
      return DateFormat.jm('en').format(date);
    } catch (_) {
      return FormatDate.call(value, addJm: true);
    }
  }
}
