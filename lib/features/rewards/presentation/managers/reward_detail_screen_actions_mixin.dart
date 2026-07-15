import 'dart:async';

import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/rewards/domain/entities/confirm_redeem_result_entity.dart';
import 'package:NexGard/features/rewards/domain/entities/redeem_reward_input.dart';
import 'package:NexGard/features/rewards/domain/entities/redeem_reward_result_entity.dart';
import 'package:NexGard/features/rewards/domain/entities/reward_entity.dart';
import 'package:NexGard/features/rewards/domain/use_case/rewards_use_cases.dart';
import 'package:NexGard/features/rewards/presentation/managers/redeem_realtime_coordinator.dart';
import 'package:NexGard/features/rewards/presentation/managers/rewards_provider.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/redeem_code_bottom_sheet.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/redeem_success_bottom_sheet.dart';
import 'package:NexGard/features/root/presentation/view/root_view.dart';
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

      // 1) Create redeem code (no confirmation yet).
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
          // 2) Show QR/code sheet, then keep listening until clinic uses it.
          final confirmResult = await _showRedeemCodeSheet(
            redeemResult,
            rewardId: reward.id,
            clinicId: clinicId,
          );
          if (!mounted) return;

          // Success sheet only after socket-driven confirm finished.
          if (confirmResult != null) {
            await _showRedeemSuccessSheet(confirmResult);
          }
        },
      );
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<ConfirmRedeemResultEntity?> _showRedeemCodeSheet(
    RedeemRewardResultEntity result, {
    required String rewardId,
    String? clinicId,
  }) async {
    final coordinator = getIt<RedeemRealtimeCoordinator>();
    // Idle until a redeem socket event arrives after the sheet is open.
    final isConfirming = ValueNotifier<bool>(false);
    final isConfirmed = ValueNotifier<bool>(result.pointsDeducted);

    late final StreamSubscription confirmSub;
    late final StreamSubscription errorSub;
    late final StreamSubscription usedSub;
    late final StreamSubscription confirmedSub;

    ConfirmRedeemResultEntity? resolvedResult;
    BuildContext? sheetNavContext;
    var sessionStarted = false;

    void completeSheet(ConfirmRedeemResultEntity confirm) {
      resolvedResult = confirm;
      isConfirming.value = false;
      isConfirmed.value = confirm.pointsDeducted;
      final navContext = sheetNavContext;
      if (navContext != null && navContext.mounted) {
        Navigator.of(navContext).pop(confirm);
      }
    }

    confirmSub = coordinator.onConfirmResult.listen(completeSheet);

    usedSub = coordinator.onUsed.listen((payload) {
      isConfirming.value = true;
      if (payload.pointsDeducted == true) {
        completeSheet(
          ConfirmRedeemResultEntity(
            redemptionId: payload.redemptionId ?? result.redemptionId,
            redeemCode: result.redeemCode,
            walletBalance: payload.walletBalance ?? result.walletBalance,
            pointsDeducted: true,
            pointsCharged: payload.pointsCharged,
          ),
        );
      }
    });

    confirmedSub = coordinator.onConfirmed.listen((_) {
      isConfirming.value = true;
    });

    errorSub = coordinator.onError.listen((message) {
      isConfirming.value = false;
      if (!mounted) return;
      UIHelper.showAlert(message, type: DialogType.error);
    });

    try {
      // Connect socket first (no pending IDs yet) so create-time events
      // that fire during /redeem cannot match a session and auto-confirm.
      await coordinator.ensureConnected();
      if (!mounted) return null;

      final sheetResult =
          await showModalBottomSheet<ConfirmRedeemResultEntity>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        isDismissible: false,
        enableDrag: false,
        scrollControlDisabledMaxHeightRatio: .8,
        builder: (sheetContext) {
          sheetNavContext = sheetContext;
          if (!sessionStarted) {
            sessionStarted = true;
            // Start listening for clinic events only once the QR sheet is up.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              unawaited(
                coordinator.startPendingSession(
                  rewardId: rewardId,
                  redemptionId: result.redemptionId,
                  code: result.redeemCode.code,
                  clinicId: clinicId,
                ),
              );
            });
          }
          final alreadyDone = resolvedResult;
          if (alreadyDone != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (sheetContext.mounted) {
                Navigator.of(sheetContext).pop(alreadyDone);
              }
            });
          }
          return ValueListenableBuilder<bool>(
            valueListenable: isConfirming,
            builder: (context, confirming, _) {
              return ValueListenableBuilder<bool>(
                valueListenable: isConfirmed,
                builder: (context, confirmed, _) {
                  return RedeemCodeBottomSheet(
                    result: result,
                    isConfirming: confirming && !confirmed,
                    isConfirmed: confirmed,
                    pointsPending: confirmed ? 0 : result.pointsPending,
                    onDone: () {
                      coordinator.clearPendingSession();
                      Navigator.of(sheetContext).pop();
                    },
                  );
                },
              );
            },
          );
        },
      );

      return sheetResult ?? resolvedResult;
    } finally {
      await confirmSub.cancel();
      await usedSub.cancel();
      await confirmedSub.cancel();
      await errorSub.cancel();
      isConfirming.dispose();
      isConfirmed.dispose();
      coordinator.clearPendingSession();
    }
  }

  Future<void> _showRedeemSuccessSheet(
    ConfirmRedeemResultEntity result,
  ) async {
    if (!mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      scrollControlDisabledMaxHeightRatio: .8,
      builder: (sheetContext) => RedeemSuccessBottomSheet(
        result: result,
        onDone: () {
          Navigator.of(sheetContext).pop();
          _invalidateRewardsScreen();
          Get.offAll(() => const RootView());
        },
      ),
    );
  }

  void _invalidateRewardsScreen() {
    ref.invalidate(rewardsProvider);
    ref.invalidate(pointsWalletProvider);
    ref.invalidate(pointsTransactionsProvider);
  }

  void onBack() => Get.back();
}
