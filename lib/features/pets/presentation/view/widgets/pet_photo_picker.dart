import 'dart:io';

import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetPhotoPicker extends StatelessWidget {
  const PetPhotoPicker({
    super.key,
    this.imageFile,
    this.onTap,
  });

  final File? imageFile;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageFile != null;

    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            customBorder: const CircleBorder(),
            splashFactory: InkRipple.splashFactory,
            splashColor: Colors.white.withAlpha(26),
            highlightColor: Colors.white.withAlpha(13),
            child: Ink(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1A2B4A).withAlpha(204),
                border: Border.all(
                  color: Colors.white.withAlpha(26),
                ),
              ),
              child: hasImage
                  ? ClipOval(
                      child: Image.file(
                        imageFile!,
                        width: 96,
                        height: 96,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Icon(
                      Icons.photo_camera_outlined,
                      color: Colors.white,
                      size: 32,
                    ),
            ),
          ),
        ),
        const Gap(12),
        Text(
          'Pet Photo'.tr,
          style: AppFont.font14W500Grey2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
