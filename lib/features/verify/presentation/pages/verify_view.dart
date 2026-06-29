import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:NexGard/features/auth/data/repositories/login_otp_verification_repo.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/verify/data/repositories/auth_verify_otp_repo_impl.dart';
import 'package:NexGard/ui/shared_widgets/scaffold_back_ground.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../../config/app_font.dart';
import '../../../../../helper/responsive.dart';
import '../../../../../ui/shared_widgets/custom_filled_button.dart';
import '../../../../../ui/shared_widgets/custom_otp.dart';
import '../../../../../ui/shared_widgets/custom_outlined_button.dart';
import '../../../../../ui/ui.dart';
import '../../domain/repositories/verification_repo.dart';
import '../manager/verify_provider.dart';

const int _kOtpLength = 5;

final codeProvider = StateProvider.autoDispose<String?>((ref) {
  return null;
});

class VerifyView extends ConsumerWidget {
  const VerifyView({
    required this.repo,
    this.isLogin = false,
    super.key,
  });

  final VerificationRepo repo;
  final bool isLogin;

  @override
  Widget build(BuildContext context, ref) {
    responsiveInit(context);
    final stateProvider = ref.watch(verifyProvider(repo));
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final notifier = ref.watch(verifyProvider(repo).notifier);
    ref.listen(verifyProvider(repo), (previous, next) {
      if (next is ErrorState) {
        UIHelper.showSnackBar(next.message, context);
      } else if (next is CloseState || next is RegisterComplete) {
        if (repo is! AuthVerifyOtpRepoImpl && repo is! LoginOtpVerificationRepo) {
          Get.back();
          final message = (next is CloseState ? next.message : null) ??
              'OTP verified successfully'.tr;
          UIHelper.showSnackBar(message, context);
        }
      }
    });
    return ScaffoldBackGround(
      title: 'Check phone number'.tr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(40.h),
                  Text(
                    'Verification code'.tr,
                    style: AppFont.font18W700NearlyWhite,
                  ),
                  Gap(20.h),
                  Row(
                    children: [
                      Flexible(
                        child: RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'we will send you otp message'.tr,
                                style: AppFont.font14W500White,
                              ),
                              const TextSpan(text: ' '),
                              TextSpan(
                                text: '(${repo.sendTo})',
                                style: AppFont.font14W700White,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(6.h),
                  CustomOTP(
                    controller: notifier.textController,
                    onChanged: (val) {
                      ref.read(codeProvider.notifier).state = val;
                    },
                  ),
                ],
              ),
            ),
            Gap(24.h),
            Consumer(
              builder: (context, ref, child) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26.w),
                  child: CustomFilledButton(
                    text: 'Verify'.tr,
                    isLoading: ref.watch(authNotifierProvider) ||
                        (stateProvider is LoadingState &&
                            stateProvider.key == 'verify'),
                    ignorePressOnNotValid: true,
                    onPressed: () async {
                      final code = ref.read(codeProvider);
                      if (code == null || code.length != _kOtpLength) return;
                      try {
                        if (repo is LoginOtpVerificationRepo) {
                          await authNotifier.verifyLoginOtp(repo.sendTo, code);
                        } else if (repo is AuthVerifyOtpRepoImpl) {
                          await authNotifier.verifyRegistrationOtp(
                            repo.userId!,
                            code,
                          );
                        } else {
                          await notifier.verify(code);
                        }
                      } catch (e) {
                        UIHelper.showAlert(e.toString(),
                            type: DialogType.error);
                      }
                    },
                    isValid: ref.watch(codeProvider)?.length == _kOtpLength,
                  ),
                );
              },
            ),
            if (stateProvider is! LoadingState) ...[
              Gap(16.h),
              StreamBuilder(
                stream: notifier.stopWatch.rawTime,
                builder: (context, snapshot) {
                  final isLoading = notifier.stopWatch.isRunning;

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 26.w),
                    child: CustomOutlinedButton(
                      text: isLoading
                          ? '${notifier.stopWatch.secondTime.value}'
                          : 'Resend'.tr,
                      isLoading: stateProvider is LoadingState &&
                          stateProvider.key == 'verify',
                      ignorePressOnNotValid: true,
                      onPressed: () async {
                        try {
                          if (repo is LoginOtpVerificationRepo) {
                            await authNotifier.requestLoginOtp(repo.sendTo);
                          } else if (repo is AuthVerifyOtpRepoImpl) {
                            await authNotifier
                                .resendRegistrationOtp(repo.userId!);
                            notifier.resend();
                          } else {
                            notifier.resend();
                          }
                        } catch (e) {
                          UIHelper.showAlert(e.toString(),
                              type: DialogType.error);
                        }
                      },
                      isValid: !isLoading,
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
