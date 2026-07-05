import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/notification_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AppScreenHeader extends StatelessWidget {
  const AppScreenHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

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
                title,
                style: AppFont.font24w600White.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 26,
                ),
              ),
              const Gap(6),
              Text(
                subtitle,
                style: AppFont.font16W600Gray2.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withAlpha(217),
                  height: 1.45,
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
