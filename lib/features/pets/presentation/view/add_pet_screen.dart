import 'dart:io';

import 'package:NexGard/features/pets/domain/entities/pet_types_entity.dart';
import 'package:NexGard/features/pets/presentation/managers/add_pet_screen_actions_mixin.dart';
import 'package:NexGard/features/pets/presentation/managers/pets_provider.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/add_pet_clinic_doctor_fields.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/add_pet_header.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_gender_selector.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_photo_picker.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddPetScreen extends ConsumerStatefulWidget {
  const AddPetScreen({super.key});

  @override
  ConsumerState<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends ConsumerState<AddPetScreen>
    with AddPetScreenActionsMixin<AddPetScreen> {
  late final FormGroup formGroup;
  final _isSubmitting = ValueNotifier(false);
  bool _defaultsApplied = false;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'name': FormControl<String>(validators: [Validators.required]),
      'petType': FormControl<String>(validators: [Validators.required]),
      'breed': FormControl<String>(validators: [Validators.required]),
      'gender': FormControl<String>(validators: [Validators.required]),
      'age': FormControl<String>(
        validators: [
          Validators.required,
          Validators.number(allowNegatives: false),
          Validators.delegate(_ageRangeValidator),
        ],
      ),
      'weight': FormControl<String>(
        validators: [
          Validators.required,
          Validators.number(allowedDecimals: 2, allowNegatives: false),
        ],
      ),
      'vetName': FormControl<String>(),
      'clinicId': FormControl<String>(),
      'doctorId': FormControl<String>(),
      'photoFile': FormControl<File>(),
    });
  }

  static Map<String, dynamic>? _ageRangeValidator(
    AbstractControl<dynamic> control,
  ) {
    final raw = control.value?.toString().trim();
    if (raw == null || raw.isEmpty) return null;
    final age = int.tryParse(raw);
    if (age == null) return {ValidationMessage.number: true};
    if (age < 0 || age >= 20) {
      return {
        ValidationMessage.max: <String, dynamic>{
          'max': 19,
          'actual': age,
        },
      };
    }
    return null;
  }

  @override
  void dispose() {
    _isSubmitting.dispose();
    formGroup.dispose();
    super.dispose();
  }

  void _applyDefaults(PetTypesEntity petTypes) {
    if (_defaultsApplied) return;
    _defaultsApplied = true;

    final genders = petTypes.selectableGenders;
    final genderControl = formGroup.control('gender');
    if (genderControl.value == null && genders.isNotEmpty) {
      final male = genders
          .where((g) => g.value.toUpperCase() == 'MALE')
          .map((g) => g.value)
          .firstOrNull;
      genderControl.value = male ?? genders.first.value;
    }
  }

  void _onClinicChanged() {
    formGroup.control('doctorId').reset();
    formGroup.control('vetName').reset();
  }

  @override
  Widget build(BuildContext context) {
    final petTypesAsync = ref.watch(petTypesProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: petTypesAsync.customWhen(
          ref: ref,
          refreshable: petTypesProvider.future,
          data: (petTypes) {
            _applyDefaults(petTypes);
            return ReactiveForm(
              formGroup: formGroup,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    child: AddPetHeader(onSkip: onSkip),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding:
                          EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ReactiveFormConsumer(
                            builder: (context, form, child) {
                              final photo =
                                  form.control('photoFile').value as File?;
                              return Center(
                                child: PetPhotoPicker(
                                  imageFile: photo,
                                  onTap: () => onPickPhoto(formGroup),
                                ),
                              );
                            },
                          ),
                          const Gap(28),
                          CustomTextField(
                            labelText: 'Pet Name'.tr,
                            hintText: 'Enter Pet\'s name'.tr,
                            formControlName: 'name',
                            radius: 12,
                          ),
                          const Gap(18),
                          CustomTextField<String>(
                            style: 3,
                            labelText: 'Pet Type'.tr,
                            hintText: 'Choose your pet type'.tr,
                            formControlName: 'petType',
                            type: TextFieldType.selectable,
                            radius: 12,
                            items: petTypes.selectableTypes
                                .map(
                                  (type) => DropdownMenuItem<String>(
                                    value: type.value,
                                    child: Text(type.label),
                                  ),
                                )
                                .toList(),
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 3,
                            labelText: 'Breed'.tr,
                            hintText: 'Enter Your Pet breed'.tr,
                            formControlName: 'breed',
                            radius: 12,
                          ),
                          const Gap(18),
                          ReactiveFormConsumer(
                            builder: (context, form, child) {
                              final gender =
                                  form.control('gender').value as String? ??
                                      '';
                              return PetGenderSelector(
                                options: petTypes.selectableGenders,
                                selected: gender,
                                onSelected: (value) {
                                  form.control('gender').value = value;
                                  form.control('gender').markAsTouched();
                                },
                              );
                            },
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 3,
                            labelText: 'Age'.tr,
                            hintText: 'Enter age in years'.tr,
                            formControlName: 'age',
                            inputType: TextInputType.number,
                            inputFormatter: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(2),
                            ],
                            radius: 12,
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 3,
                            labelText: 'Weight (kg)'.tr,
                            hintText: 'Enter pet\'s weight'.tr,
                            formControlName: 'weight',
                            inputType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatter: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d{0,2}'),
                              ),
                            ],
                            radius: 12,
                          ),
                          const Gap(18),
                          AddPetClinicDoctorFields(
                            formGroup: formGroup,
                            onClinicChanged: _onClinicChanged,
                          ),
                          const Gap(28),
                          ValueListenableBuilder<bool>(
                            valueListenable: _isSubmitting,
                            builder: (context, isSubmitting, _) {
                              return ReactiveFormConsumer(
                                builder: (context, form, child) {
                                  return CustomFilledButton(
                                    text: 'Save Pet'.tr,
                                    textSize: 16,
                                    height: 54,
                                    radius: 12,
                                    isValid: form.valid && !isSubmitting,
                                    onPressed: isSubmitting
                                        ? null
                                        : () => onSavePet(
                                              formGroup: formGroup,
                                              isSubmitting: _isSubmitting,
                                            ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
