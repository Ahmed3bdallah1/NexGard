import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/support/presentation/managers/support_navigation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthTermsCheckbox extends StatelessWidget {
  const AuthTermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppFont.font13W400Black.copyWith(
      color: Colors.white.withAlpha(179),
      height: 1.45,
    );
    final linkStyle = baseStyle.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w700,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: AppColor.primary,
            checkColor: Colors.white,
            side: BorderSide(color: Colors.white.withAlpha(179)),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: baseStyle,
              children: [
                TextSpan(text: '${'I agree to the Terms of'.tr} '),
                TextSpan(
                  text: 'Service'.tr,
                  style: linkStyle,
                  recognizer: TapGestureRecognizer()
                    ..onTap = openTermsAndConditionsScreen,
                ),
                TextSpan(text: ' ${'and'.tr} '),
                TextSpan(
                  text: 'Privacy Policy'.tr,
                  style: linkStyle,
                  recognizer: TapGestureRecognizer()
                    ..onTap = openPrivacyPolicyScreen,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
