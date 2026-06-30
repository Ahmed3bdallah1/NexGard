import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class MoreScreenHeader extends StatelessWidget {
  const MoreScreenHeader({
    super.key,
    this.onNotificationTap,
    this.hasUnreadNotifications = false,
  });

  final VoidCallback? onNotificationTap;
  final bool hasUnreadNotifications;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'More'.tr,
                style: AppFont.font12W600White.copyWith(
                  color: Colors.white.withAlpha(179),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Gap(6),
              Text(
                'Access your profile'.tr,
                style: AppFont.font24w600White.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 26,
                ),
              ),
            ],
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onNotificationTap,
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
                  if (hasUnreadNotifications)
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
        ),
      ],
    );
  }
}
