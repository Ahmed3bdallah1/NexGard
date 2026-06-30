import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/data/auth_city_options.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/register_page_actions_mixin.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/auth/presentation/view/widgets/auth_terms_checkbox.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/toggle_show_password_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage>
    with RegisterPageActionsMixin {
  late final FormGroup formGroup;

  @override
  FormGroup get registerFormGroup => formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'name': FormControl<String>(validators: [Validators.required]),
      'email': FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      'phone': FormControl<String>(validators: [Validators.required]),
      'password': FormControl<String>(
        validators: [Validators.required, Validators.minLength(6)],
      ),
      'city': FormControl<String>(validators: [Validators.required]),
      'facebookLink': FormControl<String>(),
      'instagramLink': FormControl<String>(),
      'termsAccepted': FormControl<bool>(
        value: false,
        validators: [Validators.requiredTrue],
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
    final linkIcon = Icon(
      Icons.link_rounded,
      color: Colors.white.withAlpha(179),
      size: 20,
    );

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
                    'Create Account'.tr,
                    style: AppFont.font24w600White.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Gap(8),
                  Text(
                    'Sign up to start your rewards journey'.tr,
                    style: AppFont.font16W600Gray2.copyWith(
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withAlpha(217),
                      height: 1.45,
                    ),
                  ),
                  const Gap(28),
                  CustomTextField(
                    style: 3,
                    labelText: 'Full Name'.tr,
                    hintText: 'Enter your full name'.tr,
                    formControlName: 'name',
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Email'.tr,
                    hintText: 'Enter your email'.tr,
                    formControlName: 'email',
                    inputType: TextInputType.emailAddress,
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Phone Number'.tr,
                    hintText: 'Enter your phone Number'.tr,
                    formControlName: 'phone',
                    inputType: TextInputType.phone,
                    inputFormatter: [FilteringTextInputFormatter.digitsOnly],
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Password'.tr,
                    hintText: 'Enter your password'.tr,
                    formControlName: 'password',
                    obscure:
                        ref.watch(securePasswordProvider('register_password')),
                    iconButton: ToggleShowPasswordButton(
                      iconColor: Colors.white,
                      onTap: () {
                        ref
                            .read(securePasswordProvider('register_password')
                                .notifier)
                            .state = !ref.read(
                          securePasswordProvider('register_password'),
                        );
                      },
                      showPass:
                          ref.watch(securePasswordProvider('register_password')),
                    ),
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField<String>(
                    style: 3,
                    labelText: 'City'.tr,
                    hintText: 'Choose your city'.tr,
                    formControlName: 'city',
                    type: TextFieldType.selectable,
                    radius: 12,
                    items: authCityOptions
                        .map(
                          (city) => DropdownMenuItem<String>(
                            value: city,
                            child: Text(city.tr),
                          ),
                        )
                        .toList(),
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Facebook Link'.tr,
                    hintText: 'Enter your facebook link'.tr,
                    formControlName: 'facebookLink',
                    inputType: TextInputType.url,
                    iconButton: linkIcon,
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Instagram Link'.tr,
                    hintText: 'Enter your instagram link'.tr,
                    formControlName: 'instagramLink',
                    inputType: TextInputType.url,
                    iconButton: linkIcon,
                    radius: 12,
                  ),
                  const Gap(24),
                  ReactiveFormConsumer(
                    builder: (context, form, child) {
                      return AuthTermsCheckbox(
                        value: form.control('termsAccepted').value == true,
                        onChanged: (value) {
                          form.control('termsAccepted').value = value ?? false;
                          form.control('termsAccepted').markAsTouched();
                        },
                      );
                    },
                  ),
                  const Gap(28),
                  ReactiveFormConsumer(
                    builder: (context, form, child) {
                      final isValid = form.valid;
                      final isLoading = ref.watch(authNotifierProvider);
                      return CustomFilledButton(
                        text: 'Create Account'.tr,
                        textSize: 16,
                        height: 54,
                        radius: 12,
                        isLoading: isLoading,
                        onPressed: onRegisterSubmit,
                        isValid: isValid,
                      );
                    },
                  ),
                  const Gap(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an account? '.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                      InkWell(
                        onTap: onNavigateToLogin,
                        child: Text(
                          'Login'.tr,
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
