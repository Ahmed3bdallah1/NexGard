import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../ui/ui.dart';
import 'auth_provider.dart';

mixin ForgetPasswordActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  FormGroup get forgetPasswordFormGroup;

  Future<void> onForgotPasswordSubmit() async {
    if (!forgetPasswordFormGroup.valid) {
      forgetPasswordFormGroup.markAllAsTouched();
      return;
    }

    final identifier =
        forgetPasswordFormGroup.control('email').value?.toString().trim() ??
            '';

    try {
      await ref.read(authNotifierProvider.notifier).forgotPassword(identifier);
    } catch (e) {
      UIHelper.showAlert(
        e.toString(),
        type: DialogType.error,
      );
    }
  }
}
