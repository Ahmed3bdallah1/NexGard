import 'dart:async';

import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

const int kOtpLength = 5;
const Color _kOtpPrimary = Color(0xFF43936C);

final otpCodeProvider = StateProvider.autoDispose<String?>((ref) => null);

class OTPBottomSheet extends ConsumerStatefulWidget {
  const OTPBottomSheet({
    super.key,
    required this.phoneNumber,
    required this.countryCode,
    required this.onVerify,
    this.onResend,
    this.isLoading = false,
  });

  final String phoneNumber;
  final String countryCode;
  final bool isLoading;
  final Future<void> Function(String otp) onVerify;
  final Future<void> Function()? onResend;

  @override
  ConsumerState<OTPBottomSheet> createState() => _OTPBottomSheetState();
}

class _OTPBottomSheetState extends ConsumerState<OTPBottomSheet> {
  final TextEditingController _otpController = TextEditingController();
  final ValueNotifier<int> _timerValue = ValueNotifier(30);
  final ValueNotifier<bool> _isResending = ValueNotifier(false);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _startTimer();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timerValue.value = 30;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_timerValue.value > 0) {
        _timerValue.value--;
      } else {
        timer.cancel();
      }
    });
  }

  String _maskPhoneNumber(String phone, String countryCode) {
    if (phone.length <= 4) return '$countryCode$phone';
    final lastFour = phone.substring(phone.length - 4);
    return '$countryCode ••••$lastFour';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    _timerValue.dispose();
    _isResending.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otpCode = ref.watch(otpCodeProvider);
    final keyboardHeight = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardHeight),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Verification code'.tr,
                        style: AppFont.font24w600Black.copyWith(
                          color: _kOtpPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Gap(16),
                  Text(
                    'OTP sent to your phone'.tr,
                    style: AppFont.font14W500Black.copyWith(
                      color: const Color(0xFF5C6366),
                    ),
                  ),
                  const Gap(8),
                  Text(
                    _maskPhoneNumber(widget.phoneNumber, widget.countryCode),
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.start,
                    style: AppFont.font14W600Black,
                  ),
                  const Gap(32),
                  CustomOTP(
                    lightSurface: true,
                    length: kOtpLength,
                    controller: _otpController,
                    onChanged: (value) {
                      ref.read(otpCodeProvider.notifier).state = value;
                    },
                    onCompleted: (value) {
                      ref.read(otpCodeProvider.notifier).state = value;
                    },
                  ),
                  const Gap(24),
                  ValueListenableBuilder<int>(
                    valueListenable: _timerValue,
                    builder: (context, timerValue, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _isResending,
                        builder: (context, isResending, _) {
                          final canResend = timerValue == 0 && !isResending;
                          return Center(
                            child: GestureDetector(
                              onTap: canResend
                                  ? () async {
                                      if (widget.onResend == null) return;
                                      _isResending.value = true;
                                      try {
                                        await widget.onResend!();
                                        _startTimer();
                                      } finally {
                                        if (mounted) {
                                          _isResending.value = false;
                                        }
                                      }
                                    }
                                  : null,
                              child: RichText(
                                text: TextSpan(
                                  style: AppFont.font14W500Black.copyWith(
                                    color: const Color(0xFF9CA3AF),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'Did not receive code? '.tr,
                                    ),
                                    TextSpan(
                                      text: canResend
                                          ? 'Resend'.tr
                                          : 'Resend in %ss'.trParams({
                                              's': '$timerValue',
                                            }),
                                      style: AppFont.font14W600Black.copyWith(
                                        color: canResend
                                            ? _kOtpPrimary
                                            : const Color(0xFF9CA3AF),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                  const Gap(24),
                  ValueListenableBuilder<bool>(
                    valueListenable: _isResending,
                    builder: (context, isResending, _) {
                      return CustomFilledButton(
                        text: 'Verify'.tr,
                        width: double.infinity,
                        isValid:
                            otpCode != null && otpCode.length == kOtpLength,
                        isLoading: widget.isLoading || isResending,
                        onPressed: () async {
                          if (otpCode == null ||
                              otpCode.length != kOtpLength) {
                            return;
                          }
                          await widget.onVerify(otpCode);
                        },
                        textSize: 16,
                        height: 52,
                        radius: 14,
                        color: _kOtpPrimary,
                        fontColor: Colors.white,
                        fontWeight: FontWeight.w700,
                      );
                    },
                  ),
                  const Gap(8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
