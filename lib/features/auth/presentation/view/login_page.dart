import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/enum/country_code.dart';
import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/features/auth/presentation/managers/auth_provider.dart';
import 'package:NexGard/features/auth/presentation/managers/login_page_actions_mixin.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/ui/shared_widgets/country_code_language_picker.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_reactive_form_consumer.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

final securePasswordProvider =
    StateProvider.family.autoDispose<bool, dynamic>((ref, _) => true);

final isRememberProvider = StateProvider.autoDispose<bool>((ref) => false);

const Color _kLoginPrimary = Color(0xFF43936C);

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> with LoginPageActionsMixin {
  late final FormGroup formGroup;
  final FocusNode phoneNode = FocusNode();
  final ValueNotifier<CountryCode> _selectedCountryCode = ValueNotifier(CountryCode.egypt);

  @override
  FormGroup get loginFormGroup => formGroup;

  @override
  ValueNotifier<CountryCode> get selectedCountryCode => _selectedCountryCode;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'phone': FormControl<String>(validators: [
        Validators.required,
        Validators.minLength(10),
        Validators.maxLength(11),
      ], value: ''),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (dataManager.getFingerprintEnabled() &&
          ref.read(userProvider)?.id != null) {
        onLocalAuth();
      }
    });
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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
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
                        'Login'.tr,
                        textAlign: TextAlign.start,
                        style: AppFont.font24w600Black.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        'Login with OTP sent to your phone'.tr,
                        textAlign: TextAlign.start,
                        style: AppFont.font16W600Gray2.copyWith(
                          fontWeight: FontWeight.w400,
                          color: const Color(0xFF5C6366),
                          height: 1.45,
                        ),
                      ),
                      const Gap(24),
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
                                height: 52,
                                radius: 14,
                                color: _kLoginPrimary,
                                fontColor: Colors.white,
                                fontWeight: FontWeight.w700,
                                onPressed: () => onLoginSubmit(context),
                              );
                            },
                          );
                        },
                      ),
                      const Gap(22),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Don't have an account? ".tr,
                            style: AppFont.font14W500Grey2.copyWith(
                              color: const Color(0xFF5C6366),
                            ),
                          ),
                          InkWell(
                            onTap: onNavigateToRegister,
                            child: Text(
                              'Create account'.tr,
                              style: AppFont.font14W500Grey2.copyWith(
                                color: _kLoginPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (dataManager.getFingerprintEnabled() &&
                          ref.watch(userProvider)?.id != null) ...[
                        const Gap(20),
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                thickness: 1,
                                color: Colors.grey.shade300,
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                'Or Login with fingerprint'.tr,
                                style: AppFont.font12W400Grey1.copyWith(
                                  color: const Color(0xFF5C6366),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Divider(
                                thickness: 1,
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ],
                        ),
                        const Gap(20),
                        InkWell(
                          onTap: onLocalAuth,
                          child: Center(
                            child: SvgPicture.asset(
                              Assets.base.eye,
                              width: 40,
                              height: 40,
                            ),
                          ),
                        ),
                      ],
                      const Gap(16),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
