import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:NexGard/features/auth/presentation/view/forget_password.dart';
import 'package:NexGard/features/auth/presentation/view/register_page.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'auth_provider.dart';

mixin LoginPageActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  FormGroup get loginFormGroup;

  void onNavigateToRegister() {
    Get.offAll(() => const RegisterPage());
  }

  void onForgotPassword() {
    Get.to(() => const ForgetPassword());
  }

  Future<void> onLoginSubmit() async {
    if (!loginFormGroup.valid) {
      loginFormGroup.markAllAsTouched();
      return;
    }

    final email = loginFormGroup.control('email').value?.toString().trim() ?? '';
    final password = loginFormGroup.control('password').value?.toString() ?? '';

    try {
      await ref.read(authNotifierProvider.notifier).login(
            email: email,
            password: password,
          );
    } catch (e) {
      UIHelper.showAlert(
        e.toString(),
        type: DialogType.error,
      );
    }
  }
}
