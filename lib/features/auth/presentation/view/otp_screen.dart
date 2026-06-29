import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/verify/data/repositories/forget_verify_repo_impl.dart';
import 'package:NexGard/features/verify/domain/repositories/verification_repo.dart';
import 'package:NexGard/features/verify/presentation/manager/verify_provider.dart';
import 'package:NexGard/features/verify/presentation/pages/verify_view.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_logo_app_bar.dart';
import 'package:NexGard/ui/shared_widgets/custom_otp.dart';
import 'package:NexGard/ui/shared_widgets/custom_outlined_button.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:NexGard/ui/shared_widgets/loading_widget.dart';
import 'package:NexGard/ui/shared_widgets/select_language_tile.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OtpScreen extends ConsumerWidget {
  const OtpScreen({
    required this.repo,
    super.key,
  });

  final VerificationRepo repo;

  @override
  Widget build(BuildContext context, ref) {
    final stateProvider = ref.watch(verifyProvider(repo));
    final notifier = ref.watch(verifyProvider(repo).notifier);
    ref.listen(verifyProvider(repo), (previous, next) {
      if (next is ErrorState) {
        UIHelper.showSnackBar(next.message, context);
      } else if (next is CloseState) {
        Future showAlertThenBack() async {
          if (next.message != null) {
            await UIHelper.showAlert(
              next.message!,
              context: context,
              type: next.isSuccess! ? DialogType.success : DialogType.error,
            );
          }
          Get.back();
        }

        showAlertThenBack();
      }
    });
    return Scaffold(
      appBar: CustomLogoAppbar(
        customTitleWidget: ImageOrSvg(
          Assets.base.logo.path,
          isLocal: true,
          height: 65,
        ),
        isCenterTitle: false,
        hideBackButton: true,
        buttonWidget: const Padding(
          padding: EdgeInsets.only(bottom: 18, top: 2),
          child: SelectLanguageTile(),
        ),
      ),
      body: stateProvider is LoadingState && stateProvider.key == 'all' ||
              stateProvider is CloseState
          ? const LoadingWidget()
          : SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 68),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(48),
                    Text(
                      'Check phone number'.tr,
                      style: AppFont.font20W700Black,
                    ),
                    const Gap(16),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'we will send you otp message'.tr,
                            style: AppFont.font13W400Black,
                          ),
                          TextSpan(
                            text: '(+965 ${repo.sendTo})',
                            style: AppFont.font13W600Primary,
                          ),
                        ],
                      ),
                    ),
                    const Gap(48),
                    CustomOTP(
                      controller: notifier.textController,
                      onChanged: (val) {
                        ref.read(codeProvider.notifier).state = val;
                      },
                    ),
                    const Gap(48),
                    Consumer(
                      builder: (context, ref, child) {
                        final isLoading = ref.watch(authNotifierProvider);
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 26),
                          child: CustomFilledButton(
                            text: 'Verify'.tr,
                            isLoading: isLoading ||
                                (stateProvider is LoadingState &&
                                    stateProvider.key == 'verify'),
                            ignorePressOnNotValid: true,
                            onPressed: () async {
                              try {
                                await ref
                                    .read(authNotifierProvider.notifier)
                                    .register({
                                  ...((repo as CheckPhoneRepo).data),
                                  'code':
                                      ref.read(codeProvider.notifier).state,
                                });
                              } catch (e) {
                                UIHelper.showAlert(
                                  e.toString(),
                                  type: DialogType.error,
                                );
                              }
                            },
                            isValid: ref.watch(codeProvider)?.length == 4,
                          ),
                        );
                      },
                    ),
                    const Gap(32),
                    if (stateProvider is! LoadingState) ...[
                      const Gap(16),
                      StreamBuilder(
                        stream: notifier.stopWatch.rawTime,
                        builder: (context, snapshot) {
                          final isLoading = notifier.stopWatch.isRunning;

                          return Consumer(
                            builder: (context, ref, child) {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 26),
                                child: CustomOutlinedButton(
                                  text: isLoading
                                      ? '${notifier.stopWatch.secondTime.value}'
                                      : 'Resend'.tr,
                                  isLoading: stateProvider is LoadingState &&
                                      stateProvider.key == 'verify',
                                  ignorePressOnNotValid: true,
                                  onPressed: () {
                                    notifier.resend();
                                  },
                                  isValid: !isLoading,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                    const Gap(143),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? '.tr,
                          style: AppFont.font10w400Black,
                        ),
                        InkWell(
                          onTap: () => Get.offAll(const LoginPage()),
                          child: Text(
                            'Login'.tr,
                            style: AppFont.font10w400Primary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
