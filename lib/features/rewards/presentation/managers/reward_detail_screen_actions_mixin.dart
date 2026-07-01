import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/rewards/domain/entities/redeem_reward_input.dart';
import 'package:NexGard/features/rewards/domain/entities/redeem_reward_result_entity.dart';
import 'package:NexGard/features/rewards/domain/entities/reward_entity.dart';
import 'package:NexGard/features/rewards/domain/use_case/rewards_use_cases.dart';
import 'package:NexGard/features/rewards/presentation/managers/rewards_provider.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/redeem_code_bottom_sheet.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

mixin RewardDetailScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  Future<void> onRedeemReward({
    required RewardEntity reward,
    required FormGroup formGroup,
    required ValueNotifier<bool> isSubmitting,
    required int availablePoints,
  }) async {
    if (reward.isLockedForPoints(availablePoints)) {
      UIHelper.showAlert(
        'You do not have enough points to redeem this reward.'.tr,
        type: DialogType.warning,
      );
      return;
    }

    if (reward.requiresClinic) {
      if (!formGroup.valid) {
        formGroup.markAllAsTouched();
        return;
      }
    }

    isSubmitting.value = true;
    try {
      final clinicId = reward.requiresClinic
          ? formGroup.control('clinicId').value as String?
          : null;

      final result = await getIt<RedeemRewardUseCase>().call(
        RedeemRewardInput(
          rewardId: reward.id,
          clinicId: clinicId,
        ),
      );

      if (!mounted) return;

      await result.fold(
        (failure) async {
          UIHelper.showAlert(failure.message, type: DialogType.error);
        },
        (redeemResult) async {
          ref.invalidate(pointsWalletProvider);
          ref.invalidate(rewardsProvider);
          await _showRedeemCodeSheet(redeemResult);
        },
      );
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> _showRedeemCodeSheet(RedeemRewardResultEntity result) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      scrollControlDisabledMaxHeightRatio: .8,
      builder: (sheetContext) => RedeemCodeBottomSheet(
        result: result,
        onDone: () => Navigator.of(sheetContext).pop(),
      ),
    );
  }

  void onBack() => Get.back();
}
