import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/features/profile/domain/use_cases/profile_use_cases.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

mixin PersonalInfoScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();

  void prefillFromUser(FormGroup formGroup) {
    final user = ref.read(userProvider);
    if (user == null) return;
    formGroup.patchValue({
      'fullName': user.fullName ?? '',
      'identityNumber': user.identityNumber ?? '',
      'dateOfBirth': user.dateOfBirth ?? '',
      'gender': user.gender,
      'city': user.city ?? '',
      'address': user.address ?? '',
      'email': user.email ?? '',
      'phone': user.phone ?? '',
    });
  }

  Future<void> submitProfile({
    required FormGroup formGroup,
    required ValueNotifier<bool> isSubmitting,
  }) async {
    if (!formGroup.valid) {
      formGroup.markAllAsTouched();
      return;
    }
    isSubmitting.value = true;
    try {
      final body = <String, dynamic>{
        'fullName': formGroup.control('fullName').value,
        'identityNumber': formGroup.control('identityNumber').value,
        'dateOfBirth': formGroup.control('dateOfBirth').value,
        'gender': formGroup.control('gender').value,
      };
      final city = formGroup.control('city').value as String?;
      final address = formGroup.control('address').value as String?;
      if (city != null && city.trim().isNotEmpty) body['city'] = city.trim();
      if (address != null && address.trim().isNotEmpty) {
        body['address'] = address.trim();
      }

      final result = await getIt<UpdateProfileUseCase>().call(body);
      result.fold(
        (failure) => throw failure,
        (updatedUser) {
          ref.read(userProvider.notifier).state = updatedUser;
          UIHelper.showAlert(
            'Profile updated successfully'.tr,
            type: DialogType.success,
          );
          Get.back(result: true);
        },
      );
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      isSubmitting.value = false;
    }
  }
}
