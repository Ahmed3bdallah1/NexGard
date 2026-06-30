import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationsScreenHeader extends StatelessWidget {
  const NotificationsScreenHeader({
    super.key,
    required this.onBack,
    this.onReadAll,
    this.showReadAll = true,
  });

  final VoidCallback onBack;
  final VoidCallback? onReadAll;
  final bool showReadAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
      child: Row(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onBack,
              borderRadius: BorderRadius.circular(24),
              splashFactory: InkRipple.splashFactory,
              splashColor: Colors.white.withAlpha(26),
              highlightColor: Colors.white.withAlpha(13),
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              'Notifications'.tr,
              textAlign: TextAlign.center,
              style: AppFont.font16W600NearlyWhite.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
          if (showReadAll)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onReadAll,
                borderRadius: BorderRadius.circular(8),
                splashFactory: InkRipple.splashFactory,
                splashColor: Colors.white.withAlpha(26),
                highlightColor: Colors.white.withAlpha(13),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Text(
                    'Read all'.tr,
                    style: AppFont.font14W500Grey2.copyWith(
                      color: AppColor.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            )
          else
            const SizedBox(width: 36),
        ],
      ),
    );
  }
}
