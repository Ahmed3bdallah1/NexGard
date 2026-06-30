import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'auth_provider.dart';

mixin RegisterPageActionsMixin<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  FormGroup get registerFormGroup;

  void onNavigateToLogin() {
    Get.offAll(() => const LoginPage());
  }

  Future<void> onRegisterSubmit() async {
    if (!registerFormGroup.valid) {
      registerFormGroup.markAllAsTouched();
      return;
    }

    final phone = registerFormGroup.control('phone').value?.toString().trim() ?? '';

    final body = {
      'fullName': registerFormGroup.control('name').value,
      'email': registerFormGroup.control('email').value,
      'phone': phone,
      'password': registerFormGroup.control('password').value,
      'city': registerFormGroup.control('city').value,
      'facebookLink': registerFormGroup.control('facebookLink').value,
      'instagramLink': registerFormGroup.control('instagramLink').value,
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
