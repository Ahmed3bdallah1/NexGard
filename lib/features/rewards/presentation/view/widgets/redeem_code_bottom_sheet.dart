import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/rewards/domain/entities/redeem_reward_result_entity.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_sheet_container.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';

class RedeemCodeBottomSheet extends StatelessWidget {
  const RedeemCodeBottomSheet({
    super.key,
    required this.result,
    required this.onDone,
    this.isConfirming = false,
    this.isConfirmed = false,
    this.pointsPending,
  });

  final RedeemRewardResultEntity result;
  final VoidCallback onDone;
  final bool isConfirming;
  final bool isConfirmed;
  final int? pointsPending;

  @override
  Widget build(BuildContext context) {
    final code = result.redeemCode.code;
    final pending = pointsPending ?? result.pointsPending;

    return ScanSheetContainer(
      title: 'Redeem Code',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14).copyWith(right: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A).withAlpha(179),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withAlpha(15)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Your Redeem Code is'.tr,
                    style: AppFont.font12w500Grey2.copyWith(
                      color: const Color(0xFF9098B4),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const Gap(12),
                Flexible(
                  child: Text(
                    code,
                    textAlign: TextAlign.end,
                    style: AppFont.font14W500Grey2.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (code.isNotEmpty) ...[
                  const Gap(12),
                  InkWell(
                    onTap: () => UIHelper.copy(code, context),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 15,
                      color: Colors.white.withAlpha(204),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (!isConfirmed && pending > 0) ...[
            const Gap(12),
            Text(
              'points_pending_message'
                  .trParams({'points': pending.toString()}),
              textAlign: TextAlign.center,
              style: AppFont.font12w500Grey2.copyWith(
                color: AppColor.orange,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (isConfirming) ...[
            const Gap(12),
            Text(
              'Confirming redemption...'.tr,
              textAlign: TextAlign.center,
              style: AppFont.font12w500Grey2.copyWith(
                color: AppColor.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (isConfirmed) ...[
            const Gap(12),
            Text(
              'Points deducted successfully'.tr,
              textAlign: TextAlign.center,
              style: AppFont.font12w500Grey2.copyWith(
                color: AppColor.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const Gap(28),
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.primary.withAlpha(77),
                    blurRadius: 28,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: QrImageView(
                data: result.redeemCode.qrValue,
                size: 220,
                backgroundColor: Colors.transparent,
                eyeStyle: const QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: Color(0xFF3C95E5),
                ),
                dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: Color(0xFF3C95E5),
                ),
              ),
            ),
          ),
          const Gap(28),
          CustomFilledButton(
            text: 'Done'.tr,
            height: 54,
            radius: 12,
            isValid: !isConfirming,
            onPressed: isConfirming ? null : onDone,
          ),
        ],
      ),
    );
  }
}
