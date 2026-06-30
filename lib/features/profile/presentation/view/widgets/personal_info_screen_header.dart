import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInfoScreenHeader extends StatelessWidget {
  const PersonalInfoScreenHeader({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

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
              'Personal information'.tr,
              textAlign: TextAlign.center,
              style: AppFont.font16W600NearlyWhite.copyWith(
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }
}
