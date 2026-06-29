import 'package:NexGard/features/profile/presentation/managers/personal_info_screen_actions_mixin.dart';
import 'package:NexGard/features/profile/presentation/view/widgets/personal_info_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/birth_date_picker_field.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class PersonalInfoScreen extends ConsumerStatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  ConsumerState<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends ConsumerState<PersonalInfoScreen>
    with PersonalInfoScreenActionsMixin<PersonalInfoScreen> {
  static const _primary = Color(0xFF3C9070);

  late final FormGroup formGroup;
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'fullName': FormControl<String>(validators: [Validators.required]),
      'identityNumber': FormControl<String>(validators: [Validators.required]),
      'dateOfBirth': FormControl<String>(validators: [Validators.required]),
      'gender': FormControl<String>(validators: [Validators.required]),
      'city': FormControl<String>(),
      'address': FormControl<String>(),
      'email': FormControl<String>(disabled: true),
      'phone': FormControl<String>(disabled: true),
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_prefilled) return;
      _prefilled = true;
      prefillFromUser(formGroup);
    });
  }

  @override
  void dispose() {
    formGroup.dispose();
    _isSubmitting.dispose();
    super.dispose();
  }

  Future<void> _submit() => submitProfile(
        formGroup: formGroup,
        isSubmitting: _isSubmitting,
      );

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          PersonalInfoScreenHeader(onBack: onBack),
          Expanded(
            child: ReactiveForm(
              formGroup: formGroup,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          CustomTextField(
                            style: 2,
                            labelText: 'Full name'.tr,
                            hintText: 'Enter your full name'.tr,
                            formControlName: 'fullName',
                            radius: 14,
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 2,
                            labelText: 'Identity number'.tr,
                            hintText: 'Enter identity number'.tr,
                            formControlName: 'identityNumber',
                            radius: 14,
                          ),
                          const Gap(18),
                          const BirthDatePickerField(
                            formControlName: 'dateOfBirth',
                          ),
                          const Gap(18),
                          ReactiveDropdownField<String>(
                            formControlName: 'gender',
                            decoration: InputDecoration(
                              labelText: 'Gender'.tr,
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: Color(0xFFE2E8F0),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: Color(0xFFE2E8F0),
                                ),
                              ),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'MALE',
                                child: Text('Male'.tr),
                              ),
                              DropdownMenuItem(
                                value: 'FEMALE',
                                child: Text('Female'.tr),
                              ),
                            ],
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 2,
                            labelText: 'City'.tr,
                            hintText: 'Optional'.tr,
                            formControlName: 'city',
                            radius: 14,
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 2,
                            labelText: 'Address'.tr,
                            hintText: 'Optional'.tr,
                            formControlName: 'address',
                            radius: 14,
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 2,
                            labelText: 'Email'.tr,
                            hintText: '',
                            formControlName: 'email',
                            inputType: TextInputType.emailAddress,
                            radius: 14,
                          ),
                          const Gap(18),
                          CustomTextField(
                            style: 2,
                            labelText: 'Phone number'.tr,
                            hintText: '',
                            formControlName: 'phone',
                            inputType: TextInputType.phone,
                            radius: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, bottomPad + 24),
                    child: ReactiveFormConsumer(
                      builder: (context, form, _) {
                        return ValueListenableBuilder<bool>(
                          valueListenable: _isSubmitting,
                          builder: (context, isSubmitting, _) {
                            return CustomFilledButton(
                              text: 'Save changes'.tr,
                              height: 52,
                              radius: 14,
                              color: _primary,
                              fontColor: Colors.white,
                              fontWeight: FontWeight.w700,
                              isLoading: isSubmitting,
                              isValid: form.valid,
                              onPressed: _submit,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
