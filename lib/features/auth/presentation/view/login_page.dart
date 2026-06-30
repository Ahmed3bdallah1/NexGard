import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/login_page_actions_mixin.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_reactive_form_consumer.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/toggle_show_password_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

final securePasswordProvider =
    StateProvider.family.autoDispose<bool, dynamic>((ref, _) => true);

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage>
    with LoginPageActionsMixin {
  late final FormGroup formGroup;

  @override
  FormGroup get loginFormGroup => formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      'password': FormControl<String>(
        validators: [Validators.required, Validators.minLength(6)],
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
                    'Welcome Back'.tr,
                    style: AppFont.font24w600White.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Gap(8),
                  Text(
                    'Sign in to continue your rewards journey'.tr,
                    style: AppFont.font16W600Gray2.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withAlpha(217),
                      height: 1.45,
                    ),
                  ),
                  const Gap(32),
                  CustomTextField(
                    style: 3,
                    labelText: 'Email'.tr,
                    hintText: 'Enter your email'.tr,
                    formControlName: 'email',
                    inputType: TextInputType.emailAddress,
                    radius: 12,
                  ),
                  const Gap(20),
                  CustomTextField(
                    style: 3,
                    labelText: 'Password'.tr,
                    hintText: 'Enter your password'.tr,
                    formControlName: 'password',
                    obscure: ref.watch(securePasswordProvider('login_password')),
                    iconButton: ToggleShowPasswordButton(
                      iconColor: Colors.white,
                      onTap: () {
                        ref
                            .read(securePasswordProvider('login_password')
                                .notifier)
                            .state = !ref.read(
                          securePasswordProvider('login_password'),
                        );
                      },
                      showPass:
                          ref.watch(securePasswordProvider('login_password')),
                    ),
                    radius: 12,
                  ),
                  const Gap(12),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton(
                      onPressed: onForgotPassword,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Forgot Password?'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(217),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const Gap(24),
                  CustomReactiveFormValidationConsumer(
                    formGroup: formGroup,
                    builder: (context, _, child) {
                      return Consumer(
                        builder: (context, ref, child) {
                          final isLoading = ref.watch(authNotifierProvider);
                          return CustomFilledButton(
                            isLoading: isLoading,
                            isValid: formGroup.valid,
                            text: 'Login'.tr,
                            textSize: 16,
                            height: 54,
                            radius: 12,
                            onPressed: onLoginSubmit,
                          );
                        },
                      );
                    },
                  ),
                  const Gap(28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ".tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                      InkWell(
                        onTap: onNavigateToRegister,
                        child: Text(
                          'Sign Up'.tr,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
    );
  }
}
