import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/scans/domain/entities/scan_validate_entity.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_sheet_container.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ScanUsedBottomSheet extends StatelessWidget {
  const ScanUsedBottomSheet({
    super.key,
    required this.validation,
    required this.onClose,
  });

  final ScanValidateEntity validation;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final product = validation.product;
    final imageUrl = product?.displayImageUrl;

    return ScanSheetContainer(
      title: 'QR Code Used Before',
      subtitle: validation.reason ?? 'This QR code has already been scanned.'.tr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (product != null) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1A2B4A).withAlpha(179),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withAlpha(15)),
              ),
              child: Row(
                children: [
                  ProductImage(
                    imageUrl: imageUrl,
                    width: 64,
                    height: 64,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const Gap(14),
                  Expanded(
                    child: Text(
                      product.name,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(20),
          ],
          CustomFilledButton(
            text: 'OK'.tr,
            height: 54,
            radius: 12,
            isValid: true,
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
