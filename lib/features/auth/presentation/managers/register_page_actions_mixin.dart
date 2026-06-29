import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:NexGard/core/enum/country_code.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'auth_provider.dart';

mixin RegisterPageActionsMixin<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  FormGroup get registerFormGroup;
  ValueNotifier<CountryCode> get selectedCountryCode;

  void onNavigateToLogin() {
    Get.offAll(() => const LoginPage());
  }

  Future<void> onRegisterSubmit() async {
    if (!registerFormGroup.valid) {
      registerFormGroup.markAllAsTouched();
      return;
    }

    final phoneValue = registerFormGroup.control('phone').value;
    final phoneRaw = phoneValue?.toString() ?? '';
    final countryCode = selectedCountryCode.value;
    final phone = phoneRaw.startsWith('+')
        ? phoneRaw
        : '${countryCode.code}$phoneRaw';

    final body = {
      'fullName': registerFormGroup.control('name').value,
      'identityNumber': registerFormGroup.control('identityNumber').value,
      'dateOfBirth': registerFormGroup.control('dateOfBirth').value,
      'email': registerFormGroup.control('email').value,
      'phone': phone,
      'password': registerFormGroup.control('password').value,
      'preferredLanguage': Get.locale?.languageCode ?? 'ar',
    };

    try {
      await ref.read(authNotifierProvider.notifier).register(body);
    } catch (e) {
      UIHelper.showAlert(
        e.toString(),
        type: DialogType.error,
      );
    }
  }
}
