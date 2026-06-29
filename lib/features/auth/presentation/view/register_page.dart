import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/enum/country_code.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/register_page_actions_mixin.dart';
import 'package:NexGard/ui/shared_widgets/birth_date_picker_field.dart';
import 'package:NexGard/ui/shared_widgets/country_code_language_picker.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:NexGard/ui/shared_widgets/toggle_show_password_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

const Color _kRegisterPrimary = Color(0xFF419478);

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage>
    with RegisterPageActionsMixin {
  late final FormGroup formGroup;
  final FocusNode phoneNode = FocusNode();
  final ValueNotifier<CountryCode> _selectedCountryCode =
      ValueNotifier(CountryCode.egypt);

  @override
  FormGroup get registerFormGroup => formGroup;

  @override
  ValueNotifier<CountryCode> get selectedCountryCode => _selectedCountryCode;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'name': FormControl<String>(validators: [Validators.required]),
      'email': FormControl<String>(validators: [Validators.required]),
      'phone': FormControl<String>(validators: [
        Validators.required,
        Validators.minLength(10),
        Validators.maxLength(11),
      ], value: ''),
      'password': FormControl(
        validators: [Validators.required, Validators.minLength(6)],
      ),
      're_password': FormControl(
        validators: [Validators.required, Validators.minLength(6)],
      ),
      'identityNumber': FormControl<String>(validators: [Validators.required]),
      'dateOfBirth': FormControl<String>(validators: [Validators.required]),
    }, validators: [
      Validators.mustMatch('password', 're_password'),
    ]);
  }

  @override
  void dispose() {
    formGroup.dispose();
    phoneNode.dispose();
    _selectedCountryCode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF0F2F4),
        body: SafeArea(
          child: ReactiveForm(
            formGroup: formGroup,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Gap(28),
                  Center(
                    child: ImageOrSvg(
                      AppAssets.registerLogo,
                      isLocal: true,
                      height: 88,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const Gap(28),
                  Text(
                    'Create account'.tr,
                    textAlign: TextAlign.start,
                    style: AppFont.font20W700Black.copyWith(
                      height: 1.20,
                      letterSpacing: 0.24,
                    ),
                  ),
                  const Gap(8),
                  Text(
                    'Share your basic details for personalized healthcare'.tr,
                    textAlign: TextAlign.start,
                    style: AppFont.font16W600Gray2.copyWith(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF666666),
                      height: 1.30,
                      letterSpacing: 0.24,
                    ),
                  ),
                  const Gap(24),
                  CustomTextField(
                    labelText: 'name'.tr,
                    hintText: 'Enter your full name'.tr,
                    formControlName: 'name',
                    radius: 14,
                  ),
                  const Gap(18),
                  CustomTextField(
                    labelText: 'Identity number'.tr,
                    hintText: 'Enter identity number'.tr,
                    formControlName: 'identityNumber',
                    radius: 14,
                  ),
                  const Gap(18),
                  BirthDatePickerField(formControlName: 'dateOfBirth'),
                  const Gap(18),
                  CustomTextField(
                    labelText: 'Email'.tr,
                    hintText: 'Enter your email'.tr,
                    formControlName: 'email',
                    inputType: TextInputType.emailAddress,
                    radius: 14,
                  ),
                  const Gap(18),
                  ValueListenableBuilder<CountryCode>(
                    valueListenable: _selectedCountryCode,
                    builder: (context, countryCode, _) {
                      return CustomTextField(
                        labelText: 'Mobile number'.tr,
                        hintText: 'Enter your mobile number'.tr,
                        formControlName: 'phone',
                        focusNode: phoneNode,
                        inputType: TextInputType.number,
                        iconDataPrefix: CountryCodeLanguagePicker(
                          onCountryCodeChanged: (code) {
                            _selectedCountryCode.value = code;
                          },
                        ),
                        inputFormatter: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        radius: 14,
                      );
                    },
                  ),
                  const Gap(18),
                  CustomTextField(
                    labelText: 'Password'.tr,
                    hintText: 'Enter Your Password'.tr,
                    formControlName: 'password',
                    iconButton: ToggleShowPasswordButton(
                      onTap: () {
                        ref
                                .read(securePasswordProvider('password').notifier)
                                .state =
                            !ref.read(securePasswordProvider('password'));
                      },
                      showPass: ref.watch(securePasswordProvider('password')),
                    ),
                    obscure: ref.watch(securePasswordProvider('password')),
                    radius: 14,
                  ),
                  const Gap(18),
                  CustomTextField(
                    labelText: 'confirm password'.tr,
                    hintText: 'Re-Enter Your Password'.tr,
                    formControlName: 're_password',
                    iconButton: ToggleShowPasswordButton(
                      onTap: () {
                        ref
                                .read(securePasswordProvider('re_password')
                                    .notifier)
                                .state =
                            !ref.read(securePasswordProvider('re_password'));
                      },
                      showPass:
                          ref.watch(securePasswordProvider('re_password')),
                    ),
                    obscure: ref.watch(securePasswordProvider('re_password')),
                    radius: 14,
                  ),
                  const Gap(28),
                  ReactiveFormConsumer(
                    builder: (context, form, child) {
                      final isValid = form.valid;
                      final isLoading = ref.watch(authNotifierProvider);
                      return CustomFilledButton(
                        text: 'Create new account'.tr,
                        textSize: 16,
                        height: 52,
                        radius: 14,
                        color: const Color(0xFF3C9070),
                        fontColor: Colors.white,
                        fontWeight: FontWeight.w700,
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
                          color: const Color(0xFF5C6366),
                        ),
                      ),
                      InkWell(
                        onTap: onNavigateToLogin,
                        child: Text(
                          'Login'.tr,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: _kRegisterPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Gap(24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
