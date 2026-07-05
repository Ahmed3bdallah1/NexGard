import 'dart:io';

import 'package:NexGard/core/service/image_picker_cropper.dart';
import 'package:NexGard/features/pets/domain/entities/create_pet_input.dart';
import 'package:NexGard/features/pets/domain/use_case/pets_use_cases.dart';
import 'package:NexGard/features/pets/presentation/managers/pets_provider.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

mixin AddPetScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onSkip() => Get.back();

  Future<void> onPickPhoto(FormGroup formGroup) async {
    final file = await getIt<ImagePickerService>().pickImage(crop: false);
    if (!mounted || file == null) return;
    formGroup.control('photoFile').value = file;
  }

  Future<void> onSavePet({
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
        'name': (formGroup.control('name').value as String?)?.trim(),
        'type': formGroup.control('petType').value,
        'breed': (formGroup.control('breed').value as String?)?.trim(),
        'age': int.parse(formGroup.control('age').value as String),
        'weight': double.parse(formGroup.control('weight').value as String),
        'gender': formGroup.control('gender').value,
      };

      final clinicId =
          (formGroup.control('clinicId').value as String?)?.trim();
      if (clinicId != null && clinicId.isNotEmpty) {
        body['clinicId'] = clinicId;
      }

      final doctorId =
          (formGroup.control('doctorId').value as String?)?.trim();
      if (doctorId != null && doctorId.isNotEmpty) {
        body['doctorId'] = doctorId;
      }

      final vetName = (formGroup.control('vetName').value as String?)?.trim();
      if (vetName != null && vetName.isNotEmpty) {
        body['vetName'] = vetName;
      }

      final photo = formGroup.control('photoFile').value as File?;
      final result = await getIt<CreatePetUseCase>().call(
        CreatePetInput(
          body: body,
          imagePath: photo?.path,
        ),
      );
      await result.fold(
        (failure) async => throw failure,
        (_) async {
          await UIHelper.showAlert(
            'Pet added successfully'.tr,
            type: DialogType.success,
          );
          if (!mounted) return;
          ref.invalidate(petsListProvider);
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
