import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/scans/domain/entities/scan_complete_entity.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_sheet_container.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/product_image.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ScanSuccessBottomSheet extends StatelessWidget {
  const ScanSuccessBottomSheet({
    super.key,
    required this.result,
    required this.onDone,
  });

  final ScanCompleteEntity result;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final product = result.product ?? result.scan?.product;
    final imageUrl = product?.displayImageUrl;

    return ScanSheetContainer(
      title: 'Scan Successful',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A).withAlpha(179),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withAlpha(15)),
            ),
            child: Column(
              children: [
                ProductImage(
                  imageUrl: imageUrl,
                  height: 120,
                  width: double.infinity,
                  borderRadius: BorderRadius.circular(12),
                ),
                if (product != null) ...[
                  const Gap(14),
                  Text(
                    product.name,
                    textAlign: TextAlign.center,
                    style: AppFont.font16W600NearlyWhite.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const Gap(16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Points Earned'.tr,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white.withAlpha(179),
                      ),
                    ),
                    LocalizedNumberText(
                      value: '${result.earnedPoints}',
                      beforeKey: 'scan_points_earned_before',
                      afterKey: 'scan_points_earned_after',
                      style: AppFont.font14W500Grey2.copyWith(
                        color: AppColor.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const Gap(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Wallet Balance'.tr,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white.withAlpha(179),
                      ),
                    ),
                    LocalizedNumberText(
                      value: '${result.walletBalance}',
                      beforeKey: 'scan_wallet_balance_before',
                      afterKey: 'scan_wallet_balance_after',
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                if (result.scan?.status != null) ...[
                  const Gap(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Status'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                      Text(
                        result.scan!.status,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: AppColor.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const Gap(20),
          CustomFilledButton(
            text: 'Done'.tr,
            height: 54,
            radius: 12,
            isValid: true,
            onPressed: onDone,
          ),
        ],
      ),
    );
  }
}
