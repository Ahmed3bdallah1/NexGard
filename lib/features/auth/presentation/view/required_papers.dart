import 'dart:io';

import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/service/image_picker_cropper.dart';
import 'package:NexGard/features/auth/presentation/view/create_password.dart';
import 'package:NexGard/gen/assets.gen.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/shared_widgets/custom_app_bar.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class RequiredPapersRegister extends StatefulWidget {
  const RequiredPapersRegister({super.key});

  @override
  State<RequiredPapersRegister> createState() => _RequiredPapersRegisterState();
}

class _RequiredPapersRegisterState extends State<RequiredPapersRegister> {
  late final FormGroup formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'front_id': FormControl<File>(),
      'back_id': FormControl<File>(),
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
                  'additional info'.tr,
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
                  value: 0.7,
                  color: AppColor.primary,
                  backgroundColor: Colors.transparent,
                ),
                const Gap(16),
                Text('front id photo'.tr, style: AppFont.labelTextField),
                const Gap(10),
                ReactiveFormConsumer(
                  builder: (context, form, _) {
                    final image = form.control('front_id').value;
                    return image != null
                        ? SizedBox(height: 200, child: Image.file(image))
                        : InkWell(
                            onTap: () async {
                              final file = await getIt
                                  .call<ImagePickerService>()
                                  .pickImage();
                              form.control('front_id').updateValue(file);
                            },
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.grey.withAlpha(41),
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        CupertinoIcons.cloud_upload_fill,
                                        color: Colors.black.withAlpha(166),
                                      ),
                                      const Gap(5),
                                      Text(
                                        'please upload the required files'.tr,
                                        style: AppFont.labelTextField.copyWith(
                                          color: Colors.black.withAlpha(166),
                                        ),
                                      ),
                                      const Gap(10),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Text(
                                      'download_info'.tr,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: AppFont.subLabelTextField.copyWith(
                                        color: Colors.black.withAlpha(166),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                  },
                ),
                const Gap(10),
                Text('back id photo'.tr, style: AppFont.labelTextField),
                const Gap(10),
                ReactiveFormConsumer(
                  builder: (context, form, _) {
                    final image = form.control('back_id').value;
                    return image != null
                        ? SizedBox(height: 200, child: Image.file(image))
                        : InkWell(
                            onTap: () async {
                              final file = await getIt
                                  .call<ImagePickerService>()
                                  .pickImage();
                              form.control('back_id').updateValue(file);
                            },
                            child: Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.grey.withAlpha(41),
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        CupertinoIcons.cloud_upload_fill,
                                        color: Colors.black.withAlpha(166),
                                      ),
                                      const Gap(5),
                                      Text(
                                        'please upload the required files'.tr,
                                        style: AppFont.labelTextField.copyWith(
                                          color: Colors.black.withAlpha(166),
                                        ),
                                      ),
                                      const Gap(10),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                    ),
                                    child: Text(
                                      'download_info'.tr,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: AppFont.subLabelTextField.copyWith(
                                        color: Colors.black.withAlpha(166),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                  },
                ),
                const Gap(20),
                CustomFilledButton(
                  onPressed: () => Get.to(
                    () => const CreatePassword(
                      identifier: '',
                      code: '',
                    ),
                  ),
                  text: 'next'.tr,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
