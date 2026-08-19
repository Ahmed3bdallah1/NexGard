import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../../../ui/ui.dart';
import 'auth_provider.dart';

mixin CreatePasswordActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  FormGroup get createPasswordFormGroup;

  String get identifier;

  String get code;

  Future<void> onResetPasswordSubmit() async {
    if (!createPasswordFormGroup.valid) {
      createPasswordFormGroup.markAllAsTouched();
      return;
    }

    final newPassword =
        createPasswordFormGroup.control('password').value?.toString() ?? '';

    try {
      await ref.read(authNotifierProvider.notifier).resetPassword(
            identifier: identifier,
            code: code,
            newPassword: newPassword,
          );
    } catch (e) {
      UIHelper.showAlert(
        e.toString(),
        type: DialogType.error,
      );
    }
  }
}
