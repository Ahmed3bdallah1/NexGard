import 'package:NexGard/features/pets/data/pet_type_options.dart';
import 'package:NexGard/features/pets/presentation/managers/add_pet_screen_actions_mixin.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/add_pet_header.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_gender_selector.dart';
import 'package:NexGard/features/pets/presentation/view/widgets/pet_photo_picker.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen>
    with AddPetScreenActionsMixin<AddPetScreen> {
  late final FormGroup formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'name': FormControl<String>(validators: [Validators.required]),
      'petType': FormControl<String>(validators: [Validators.required]),
      'breed': FormControl<String>(validators: [Validators.required]),
      'gender': FormControl<String>(
        value: PetGenderSelector.male,
        validators: [Validators.required],
      ),
      'age': FormControl<String>(
        validators: [Validators.required, Validators.number()],
      ),
      'weight': FormControl<String>(
        validators: [Validators.required, Validators.number()],
      ),
      'vetName': FormControl<String>(),
    });
  }

  @override
  void dispose() {
    formGroup.dispose();
    super.dispose();
  }

  @override
  void onSavePet() {
    if (!formGroup.valid) {
      formGroup.markAllAsTouched();
      return;
    }
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: ReactiveForm(
          formGroup: formGroup,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                child: AddPetHeader(
                  onSkip: onSkip,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: PetPhotoPicker(onTap: onPickPhoto),
                      ),
                      const Gap(28),
                      CustomTextField(
                        style: 3,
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
                        items: petTypeOptions
                            .map(
                              (type) => DropdownMenuItem<String>(
                                value: type,
                                child: Text(type.tr),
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
                                  PetGenderSelector.male;
                          return PetGenderSelector(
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
                            RegExp(r'^\d*\.?\d*'),
                          ),
                        ],
                        radius: 12,
                      ),
                      const Gap(18),
                      CustomTextField(
                        style: 3,
                        labelText: 'Vet Name (Optional)'.tr,
                        hintText: 'Enter vet name'.tr,
                        formControlName: 'vetName',
                        radius: 12,
                      ),
                      const Gap(28),
                      ReactiveFormConsumer(
                        builder: (context, form, child) {
                          return CustomFilledButton(
                            text: 'Save Pet'.tr,
                            textSize: 16,
                            height: 54,
                            radius: 12,
                            isValid: form.valid,
                            onPressed: onSavePet,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
