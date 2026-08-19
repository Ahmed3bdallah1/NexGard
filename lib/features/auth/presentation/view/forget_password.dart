import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/forget_password_actions_mixin.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_reactive_form_consumer.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ForgetPassword extends ConsumerStatefulWidget {
  const ForgetPassword({super.key});

  @override
  ConsumerState<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends ConsumerState<ForgetPassword>
    with ForgetPasswordActionsMixin {
  late final FormGroup formGroup;

  @override
  FormGroup get forgetPasswordFormGroup => formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
    });
  }

  @override
  void dispose() {
    formGroup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ReactiveForm(
          formGroup: formGroup,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Forgot Password'.tr,
                  style: AppFont.font24w600White.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(8),
                Text(
                  'Enter your email to receive a reset code'.tr,
                  style: AppFont.font16W600Gray2.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withAlpha(217),
                    height: 1.45,
                  ),
                ),
                const Gap(32),
                CustomTextField(
                  labelText: 'Email'.tr,
                  hintText: 'Enter your email'.tr,
                  formControlName: 'email',
                  inputType: TextInputType.emailAddress,
                  radius: 12,
                ),
                const Gap(32),
                CustomReactiveFormValidationConsumer(
                  formGroup: formGroup,
                  builder: (context, _, child) {
                    return Consumer(
                      builder: (context, ref, child) {
                        final isLoading = ref.watch(authNotifierProvider);
                        return CustomFilledButton(
                          isLoading: isLoading,
                          isValid: formGroup.valid,
                          text: 'Send reset code'.tr,
                          textSize: 16,
                          height: 54,
                          radius: 12,
                          onPressed: onForgotPasswordSubmit,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
