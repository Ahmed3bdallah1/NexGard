import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_provider.dart';
import 'package:NexGard/features/notifications/presentation/view/notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class NotificationIconButton extends ConsumerWidget {
  const NotificationIconButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasUnread = ref.watch(unreadNotificationsCountProvider) > 0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => Get.to(() => const NotificationsScreen()),
        borderRadius: BorderRadius.circular(24),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(26),
        highlightColor: Colors.white.withAlpha(13),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SvgPicture.asset(
                AppAssets.notification,
                width: 24,
                height: 24,
              ),
              if (hasUnread)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColor.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
