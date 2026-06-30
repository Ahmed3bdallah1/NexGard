import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddPetHeader extends StatelessWidget {
  const AddPetHeader({
    super.key,
    this.onBack,
    this.onSkip,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onBack ?? () => Get.back(),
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
            'Add Pet Info'.tr,
            textAlign: TextAlign.center,
            style: AppFont.font16W600NearlyWhite.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onSkip,
            borderRadius: BorderRadius.circular(8),
            splashFactory: InkRipple.splashFactory,
            splashColor: Colors.white.withAlpha(26),
            highlightColor: Colors.white.withAlpha(13),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Text(
                'Skip'.tr,
                style: AppFont.font14W500Grey2.copyWith(
                  color: Colors.white.withAlpha(179),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
