import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:NexGard/core/enum/country_code.dart';
import 'package:NexGard/features/auth/presentation/view/register_page.dart';
import 'package:NexGard/features/auth/presentation/view/widgets/otp_bottom_sheet.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/root/presentation/view/root_view.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'auth_provider.dart';

mixin LoginPageActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  FormGroup get loginFormGroup;
  ValueNotifier<CountryCode> get selectedCountryCode;

  Future<void> onLocalAuth() async {
    final local = getIt<LocalAuthentication>();
    if (await local.authenticate(localizedReason: 'Authenticate To Login'.tr)) {
      Get.offAll(() => const RootView());
    }
  }

  void onNavigateToRegister() {
    Get.offAll(() => const RegisterPage());
  }

  Future<void> onLoginSubmit(BuildContext context) async {
    if (!loginFormGroup.valid) {
      loginFormGroup.markAllAsTouched();
      return;
    }

    final phoneValue = loginFormGroup.control('phone').value;
    final phoneRaw = phoneValue?.toString() ?? '';
    final countryCode = selectedCountryCode.value;
    final phoneWithCountryCode = phoneRaw.startsWith('+')
        ? phoneRaw
        : '${countryCode.code}$phoneRaw';

    try {
      await ref.read(authNotifierProvider.notifier).requestLoginOtp(
            phoneWithCountryCode,
          );
      if (!context.mounted) return;

      ref.read(otpCodeProvider.notifier).state = null;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        builder: (sheetContext) {
          return Consumer(
            builder: (context, ref, _) {
              return OTPBottomSheet(
                phoneNumber: phoneRaw,
                countryCode: countryCode.code,
                isLoading: ref.watch(authNotifierProvider),
                onVerify: (otp) async {
                  Navigator.pop(sheetContext);
                  await ref.read(authNotifierProvider.notifier).verifyLoginOtp(
                        phoneWithCountryCode,
                        otp,
                      );
                },
                onResend: () async {
                  await ref.read(authNotifierProvider.notifier).requestLoginOtp(
                        phoneWithCountryCode,
                      );
                },
              );
            },
          );
        },
      );
    } catch (e) {
      UIHelper.showAlert(
        e.toString(),
        type: DialogType.error,
      );
    }
  }
}
