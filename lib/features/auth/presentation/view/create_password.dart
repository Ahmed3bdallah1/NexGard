import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/create_password_actions_mixin.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_reactive_form_consumer.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/toggle_show_password_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CreatePassword extends ConsumerStatefulWidget {
  const CreatePassword({
    super.key,
    required this.identifier,
    required this.code,
  });

  final String identifier;
  final String code;

  @override
  ConsumerState<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends ConsumerState<CreatePassword>
    with CreatePasswordActionsMixin {
  late final FormGroup formGroup;

  @override
  FormGroup get createPasswordFormGroup => formGroup;

  @override
  String get identifier => widget.identifier;

  @override
  String get code => widget.code;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup(
      {
        'password': FormControl<String>(
          validators: [
            Validators.required,
            Validators.minLength(8),
            Validators.maxLength(64),
          ],
        ),
        'confirm': FormControl<String>(
          validators: [Validators.required],
        ),
      },
      validators: [
        Validators.mustMatch('password', 'confirm'),
      ],
    );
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
                  'Create new password'.tr,
                  style: AppFont.font24w600White.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(8),
                Text(
                  'Enter a new password for your account'.tr,
                  style: AppFont.font16W600Gray2.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withAlpha(217),
                    height: 1.45,
                  ),
                ),
                const Gap(32),
                CustomTextField(
                  labelText: 'Password'.tr,
                  hintText: 'Enter your password'.tr,
                  formControlName: 'password',
                  obscure: ref.watch(securePasswordProvider('reset_password')),
                  iconButton: ToggleShowPasswordButton(
                    iconColor: Colors.white,
                    onTap: () {
                      ref
                          .read(
                            securePasswordProvider('reset_password').notifier,
                          )
                          .state = !ref.read(
                        securePasswordProvider('reset_password'),
                      );
                    },
                    showPass:
                        ref.watch(securePasswordProvider('reset_password')),
                  ),
                  radius: 12,
                ),
                const Gap(20),
                CustomTextField(
                  labelText: 'confirm password'.tr,
                  hintText: 'Re-Enter Your Password'.tr,
                  formControlName: 'confirm',
                  obscure:
                      ref.watch(securePasswordProvider('reset_confirm')),
                  iconButton: ToggleShowPasswordButton(
                    iconColor: Colors.white,
                    onTap: () {
                      ref
                          .read(
                            securePasswordProvider('reset_confirm').notifier,
                          )
                          .state = !ref.read(
                        securePasswordProvider('reset_confirm'),
                      );
                    },
                    showPass:
                        ref.watch(securePasswordProvider('reset_confirm')),
                  ),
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
                          text: 'Reset Password'.tr,
                          textSize: 16,
                          height: 54,
                          radius: 12,
                          onPressed: onResetPasswordSubmit,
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
