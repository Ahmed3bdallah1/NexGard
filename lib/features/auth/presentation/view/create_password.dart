import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/auth/presentation/view/login_page.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/root/presentation/view/root_view.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/ui/shared_widgets/custom_app_bar.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:NexGard/ui/shared_widgets/toggle_show_password_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CreatePassword extends StatefulWidget {
  const CreatePassword({super.key});

  @override
  State<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends State<CreatePassword> {
  late final FormGroup formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'password': FormControl<String>(validators: [Validators.required]),
      'confirm': FormControl<String>(validators: [Validators.required]),
    });
  }

  @override
  void dispose() {
    formGroup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: '',
        customTitleWidget: ImageOrSvg(
          Assets.base.logo.path,
          isLocal: true,
        ),
      ),
      body: ReactiveForm(
        formGroup: formGroup,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(16),
                Text(
                  'Create password'.tr,
                  style: AppFont.font18W700Black,
                ),
                const Gap(8),
                Text(
                  'Verification completed successfully, complete the following information data'
                      .tr,
                  style: AppFont.font13W600Grey2,
                ),
                const Gap(16),
                LinearProgressIndicator(
                  minHeight: 10,
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  value: 1,
                  color: AppColor.primary,
                  backgroundColor: Colors.transparent,
                ),
                const Gap(48),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'password'.tr,
                        style: AppFont.labelTextField,
                      ),
                      TextSpan(
                        text: '*',
                        style: AppFont.labelTextField.copyWith(
                          color: Colors.red,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(16),
                Consumer(
                  builder: (context, ref, _) {
                    return CustomTextField(
                      formControlName: 'password',
                      hintText: '**********',
                      iconButton: ToggleShowPasswordButton(
                        onTap: () {
                          ref
                                  .read(securePasswordProvider('password').notifier)
                                  .state =
                              !ref.read(securePasswordProvider('password'));
                        },
                        showPass: ref.watch(securePasswordProvider('password')),
                      ),
                      obscure: ref.watch(securePasswordProvider('password')),
                    );
                  },
                ),
                const Gap(16),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'confirm password'.tr,
                        style: AppFont.labelTextField,
                      ),
                      TextSpan(
                        text: '*',
                        style: AppFont.labelTextField.copyWith(
                          color: Colors.red,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(16),
                Consumer(
                  builder: (context, ref, _) {
                    return CustomTextField(
                      formControlName: 'confirm',
                      hintText: '**********',
                      iconButton: ToggleShowPasswordButton(
                        onTap: () {
                          ref
                                  .read(securePasswordProvider('confirm').notifier)
                                  .state =
                              !ref.read(securePasswordProvider('confirm'));
                        },
                        showPass: ref.watch(securePasswordProvider('confirm')),
                      ),
                      obscure: ref.watch(securePasswordProvider('confirm')),
                    );
                  },
                ),
                const Gap(24),
                ReactiveFormConsumer(
                  builder: (context, form, _) {
                    final isValid = form.valid &&
                        form.controls['password']!.value ==
                            form.controls['confirm']!.value;
                    return CustomFilledButton(
                      text: 'next'.tr,
                      onPressed: () => Get.to(() => const RootView()),
                      isValid: isValid,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
