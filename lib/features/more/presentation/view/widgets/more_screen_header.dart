import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/notification_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class MoreScreenHeader extends StatelessWidget {
  const MoreScreenHeader({super.key});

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
        const NotificationIconButton(),
      ],
    );
  }
}
