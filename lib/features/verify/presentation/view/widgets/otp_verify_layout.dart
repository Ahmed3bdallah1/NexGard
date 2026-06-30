import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_otp.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OtpVerifyLayout extends StatelessWidget {
  const OtpVerifyLayout({
    super.key,
    required this.otpController,
    required this.onCodeChanged,
    required this.codeLength,
    required this.currentCode,
    required this.onSend,
    required this.onResend,
    required this.isLoading,
    required this.canResend,
    this.resendSeconds,
  });

  final TextEditingController otpController;
  final ValueChanged<String> onCodeChanged;
  final int codeLength;
  final String? currentCode;
  final VoidCallback onSend;
  final VoidCallback onResend;
  final bool isLoading;
  final bool canResend;
  final int? resendSeconds;

  @override
  Widget build(BuildContext context) {
    final isValid =
        currentCode != null && currentCode!.length == codeLength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Gap(40),
        Text(
          'Enter OTP Code'.tr,
          textAlign: TextAlign.center,
          style: AppFont.font24w600White.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 26,
          ),
        ),
        const Gap(12),
        Text(
          'The code has been sent via WhatsApp'.tr,
          textAlign: TextAlign.center,
          style: AppFont.font16W600Gray2.copyWith(
            fontWeight: FontWeight.w400,
            color: Colors.white.withAlpha(217),
            height: 1.45,
          ),
        ),
        const Gap(48),
        LayoutBuilder(
          builder: (context, constraints) {
            const fieldGap = 10.0;
            final fieldWidth =
                ((constraints.maxWidth - fieldGap * (codeLength - 1)) /
                        codeLength)
                    .clamp(48.0, 56.0);

            return CustomOTP(
              fieldStyle: OtpFieldStyle.dark,
              length: codeLength,
              controller: otpController,
              fieldWidth: fieldWidth,
              fieldGap: fieldGap,
              onChanged: onCodeChanged,
            );
          },
        ),
        const Spacer(),
        const _WhatsAppBadge(),
        const Gap(16),
        Center(
          child: GestureDetector(
            onTap: canResend ? onResend : null,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${"Didn't receive the code?".tr} ",
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white.withAlpha(179),
                  ),
                ),
                if (canResend)
                  Text(
                    'Resend'.tr,
                    style: AppFont.font14W500Grey2.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                else
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Resend in '.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${resendSeconds ?? 0}',
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'seconds_short'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const Gap(32),
        CustomFilledButton(
          text: 'Send'.tr,
          textSize: 16,
          height: 54,
          radius: 12,
          isValid: isValid,
          isLoading: isLoading,
          onPressed: onSend,
        ),
        const Gap(24),
      ],
    );
  }
}

class _WhatsAppBadge extends StatelessWidget {
  const _WhatsAppBadge();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF6B4EFF),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6B4EFF).withAlpha(77),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          'M',
          style: AppFont.font14W500Grey2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
