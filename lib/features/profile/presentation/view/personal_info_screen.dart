import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/features/auth/data/auth_city_options.dart';
import 'package:NexGard/features/profile/presentation/managers/personal_info_screen_actions_mixin.dart';
import 'package:NexGard/features/profile/presentation/view/widgets/personal_info_screen_header.dart';
import 'package:NexGard/features/profile/presentation/view/widgets/profile_avatar_picker.dart';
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
  late final FormGroup formGroup;
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'fullName': FormControl<String>(validators: [Validators.required]),
      'email': FormControl<String>(disabled: true),
      'phone': FormControl<String>(disabled: true),
      'city': FormControl<String>(),
      'facebookLink': FormControl<String>(),
      'instagramLink': FormControl<String>(),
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
    final user = ref.watch(userProvider);
    final profileImage = user?.profileImage ?? user?.avatarUrl;
    final linkIcon = Icon(
      Icons.link_rounded,
      color: Colors.white.withAlpha(179),
      size: 20,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            PersonalInfoScreenHeader(onBack: onBack),
            Expanded(
              child: ReactiveForm(
                formGroup: formGroup,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(
                              child: ProfileAvatarPicker(
                                imageUrl: profileImage,
                                onTap: onPickProfilePhoto,
                              ),
                            ),
                            const Gap(28),
                            CustomTextField(
                              style: 3,
                              labelText: 'Full Name'.tr,
                              hintText: 'Enter your full name'.tr,
                              formControlName: 'fullName',
                              radius: 12,
                            ),
                            const Gap(18),
                            CustomTextField(
                              style: 3,
                              labelText: 'Email'.tr,
                              hintText: 'Enter your email'.tr,
                              formControlName: 'email',
                              inputType: TextInputType.emailAddress,
                              radius: 12,
                            ),
                            const Gap(18),
                            CustomTextField(
                              style: 3,
                              labelText: 'Phone Number'.tr,
                              hintText: 'Enter your phone Number'.tr,
                              formControlName: 'phone',
                              inputType: TextInputType.phone,
                              radius: 12,
                            ),
                            const Gap(18),
                            CustomTextField<String>(
                              style: 3,
                              labelText: 'City'.tr,
                              hintText: 'Choose your city'.tr,
                              formControlName: 'city',
                              type: TextFieldType.selectable,
                              radius: 12,
                              items: authCityOptions
                                  .map(
                                    (city) => DropdownMenuItem<String>(
                                      value: city,
                                      child: Text(city.tr),
                                    ),
                                  )
                                  .toList(),
                            ),
                            const Gap(18),
                            CustomTextField(
                              style: 3,
                              labelText: 'Facebook Link'.tr,
                              hintText: 'Enter your facebook link'.tr,
                              formControlName: 'facebookLink',
                              inputType: TextInputType.url,
                              iconButton: linkIcon,
                              radius: 12,
                            ),
                            const Gap(18),
                            CustomTextField(
                              style: 3,
                              labelText: 'Instagram Link'.tr,
                              hintText: 'Enter your instagram link'.tr,
                              formControlName: 'instagramLink',
                              inputType: TextInputType.url,
                              iconButton: linkIcon,
                              radius: 12,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, 16, 20, bottomPad + 24),
                      child: ReactiveFormConsumer(
                        builder: (context, form, _) {
                          return ValueListenableBuilder<bool>(
                            valueListenable: _isSubmitting,
                            builder: (context, isSubmitting, _) {
                              return CustomFilledButton(
                                text: 'Save changes'.tr,
                                textSize: 16,
                                height: 54,
                                radius: 12,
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
      ),
    );
  }
}
