import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:NexGard/config/api_path.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/verify/data/repositories/auth_verify_otp_repo_impl.dart';
import 'package:NexGard/features/verify/presentation/view/widgets/otp_verify_layout.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../../domain/repositories/verification_repo.dart';
import '../manager/verify_provider.dart';

const int _kOtpLength = 6;

final codeProvider = StateProvider.autoDispose<String?>((ref) => null);

class VerifyView extends ConsumerWidget {
  const VerifyView({
    required this.repo,
    super.key,
  });

  final VerificationRepo repo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateProvider = ref.watch(verifyProvider(repo));
    final authNotifier = ref.read(authNotifierProvider.notifier);
    final notifier = ref.watch(verifyProvider(repo).notifier);
    final identifier = repo.identifier ?? repo.sendTo;

    ref.listen(verifyProvider(repo), (previous, next) {
      if (next is ErrorState) {
        UIHelper.showSnackBar(next.message, context);
      } else if (next is CloseState || next is RegisterComplete) {
        if (repo is! AuthVerifyOtpRepoImpl) {
          Get.back();
          final message = (next is CloseState ? next.message : null) ??
              'OTP verified successfully'.tr;
          UIHelper.showSnackBar(message, context);
        }
      }
    });

    final isVerifying = ref.watch(authNotifierProvider) ||
        (stateProvider is LoadingState && stateProvider.key == 'verify');

    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Padding(
                padding: EdgeInsets.only(
                  left: 12,
                  right: 12,
                  bottom: MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: StreamBuilder(
                    stream: notifier.stopWatch.rawTime,
                    builder: (context, snapshot) {
                      final isTimerRunning = notifier.stopWatch.isRunning;
                      final seconds = notifier.stopWatch.secondTime.value;

                      return OtpVerifyLayout(
                        otpController: notifier.textController,
                        codeLength: _kOtpLength,
                        currentCode: ref.watch(codeProvider),
                        isLoading: isVerifying,
                        canResend: !isTimerRunning,
                        resendSeconds: seconds,
                        onCodeChanged: (value) {
                          ref.read(codeProvider.notifier).state = value;
                        },
                        onSend: () => _onSend(
                          ref,
                          authNotifier,
                          notifier,
                          identifier,
                        ),
                        onResend: () => _onResend(
                          ref,
                          authNotifier,
                          notifier,
                          identifier,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
    );
  }

  Future<void> _onSend(
    WidgetRef ref,
    AuthNotifier authNotifier,
    VerifyNotifier notifier,
    String identifier,
  ) async {
    final code = ref.read(codeProvider);
    if (code == null || code.length != _kOtpLength) return;

    try {
      final otpRepo = repo;
      if (otpRepo is AuthVerifyOtpRepoImpl) {
        if (otpRepo.purpose == AuthOtpPurpose.resetPassword) {
          authNotifier.openCreatePassword(
            identifier: identifier,
            code: code,
          );
          return;
        }
        await authNotifier.verifyRegistrationOtp(
          identifier: identifier,
          code: code,
        );
      } else {
        await notifier.verify(code, emailOrPhone: identifier);
      }
    } catch (e) {
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    }
  }

  Future<void> _onResend(
    WidgetRef ref,
    AuthNotifier authNotifier,
    VerifyNotifier notifier,
    String identifier,
  ) async {
    try {
      final otpRepo = repo;
      if (otpRepo is AuthVerifyOtpRepoImpl) {
        if (otpRepo.purpose == AuthOtpPurpose.resetPassword) {
          await authNotifier.resendResetPasswordOtp(identifier);
        } else {
          await authNotifier.resendRegistrationOtp(identifier);
        }
        await notifier.resend();
      } else {
        await notifier.resend();
      }
    } catch (e) {
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    }
  }
}
