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

  void onPickProfilePhoto() {}

  void prefillFromUser(FormGroup formGroup) {
    final user = ref.read(userProvider);
    if (user == null) return;
    formGroup.patchValue({
      'fullName': user.fullName ?? '',
      'email': user.email ?? '',
      'phone': user.phone ?? '',
      'city': user.city ?? '',
      'facebookLink': user.facebookLink ?? '',
      'instagramLink': user.instagramLink ?? '',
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
        'fullName': (formGroup.control('fullName').value as String?)?.trim(),
      };

      final city = formGroup.control('city').value as String?;
      final facebookLink =
          formGroup.control('facebookLink').value as String?;
      final instagramLink =
          formGroup.control('instagramLink').value as String?;

      if (city != null && city.trim().isNotEmpty) {
        body['city'] = city.trim();
      }
      if (facebookLink != null && facebookLink.trim().isNotEmpty) {
        body['facebookLink'] = facebookLink.trim();
      }
      if (instagramLink != null && instagramLink.trim().isNotEmpty) {
        body['instagramLink'] = instagramLink.trim();
      }

      final result = await getIt<UpdateProfileUseCase>().call(body);
      await result.fold(
        (failure) async => throw failure,
        (updatedUser) async {
          ref.read(userProvider.notifier).state = updatedUser;
          await UIHelper.showAlert(
            'Profile updated successfully'.tr,
            type: DialogType.success,
          );
          if (!mounted) return;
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
