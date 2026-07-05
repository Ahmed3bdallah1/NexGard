import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/notification_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.userName,
  });

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Hi, '.tr,
                    style: AppFont.font24w600White.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 26,
                    ),
                  ),
                  Flexible(
                    child: Text(
                      userName,
                      style: AppFont.font24w600White.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 26,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const Gap(6),
              Text(
                'Ready to earn rewards?'.tr,
                style: AppFont.font16W600Gray2.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withAlpha(217),
                  height: 1.4,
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
