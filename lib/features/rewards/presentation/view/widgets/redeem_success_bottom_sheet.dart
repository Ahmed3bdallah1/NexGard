import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/rewards/domain/entities/confirm_redeem_result_entity.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_sheet_container.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RedeemSuccessBottomSheet extends StatelessWidget {
  const RedeemSuccessBottomSheet({
    super.key,
    required this.result,
    required this.onDone,
  });

  final ConfirmRedeemResultEntity result;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final code = result.redeemCode.code;

    return ScanSheetContainer(
      title: 'Redeem Successful',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColor.primary.withAlpha(38),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: AppColor.primary,
                size: 40,
              ),
            ),
          ),
          const Gap(16),
          Text(
            'Reward redeemed successfully'.tr,
            textAlign: TextAlign.center,
            style: AppFont.font14W500Grey2.copyWith(
              color: Colors.white.withAlpha(204),
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A).withAlpha(179),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withAlpha(15)),
            ),
            child: Column(
              children: [
                if (code.isNotEmpty) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Redeem Code'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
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
                    ],
                  ),
                  const Gap(12),
                ],
                if (result.pointsCharged != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Points Deducted'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                      LocalizedNumberText(
                        value: '${result.pointsCharged}',
                        beforeKey: 'scan_points_earned_before',
                        afterKey: 'scan_points_earned_after',
                        style: AppFont.font14W500Grey2.copyWith(
                          color: AppColor.danger,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const Gap(12),
                ],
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
