import 'package:NexGard/features/support/presentation/managers/support_navigation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatFab extends StatelessWidget {
  const ChatFab({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap ?? openSupportTickets,
        customBorder: const CircleBorder(),
        splashFactory: InkRipple.splashFactory,
        splashColor: const Color(0xFF0B1528).withAlpha(26),
        highlightColor: const Color(0xFF0B1528).withAlpha(13),
        child: Ink(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            CupertinoIcons.chat_bubble_2_fill,
            color: Color(0xFF0B1528),
            size: 30,
          ),
        ),
      ),
    );
  }
}
