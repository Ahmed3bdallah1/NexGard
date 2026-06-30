import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/notifications/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class NotificationItemCard extends StatelessWidget {
  const NotificationItemCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final NotificationEntity notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Color(0xFF1A2B4A).withAlpha(isUnread ? 204 : 153),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isUnread
                  ? AppColor.primary.withAlpha(51)
                  : Colors.white.withAlpha(15),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColor.primary.withAlpha(51),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  AppAssets.notification,
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(
                    AppColor.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(6),
                    Text(
                      notification.body,
                      style: AppFont.font12w500Grey2.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
