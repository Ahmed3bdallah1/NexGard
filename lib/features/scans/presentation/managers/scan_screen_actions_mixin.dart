import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/scans/presentation/managers/scan_history_provider.dart';
import 'package:NexGard/features/scans/domain/entities/complete_scan_input.dart';
import 'package:NexGard/features/scans/domain/entities/scan_complete_entity.dart';
import 'package:NexGard/features/scans/domain/entities/scan_validate_entity.dart';
import 'package:NexGard/features/scans/domain/use_case/scans_use_cases.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_purchase_details_sheet.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_success_bottom_sheet.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_used_bottom_sheet.dart';
import 'package:NexGard/main.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

mixin ScanScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  final MobileScannerController scannerController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
  );

  bool _isProcessing = false;
  String? _lastScannedCode;
  final ValueNotifier<bool> _isSubmittingPurchase = ValueNotifier(false);

  ValueNotifier<bool> get isSubmittingPurchase => _isSubmittingPurchase;

  @override
  void dispose() {
    _isSubmittingPurchase.dispose();
    scannerController.dispose();
    super.dispose();
  }

  void onBack() => Get.back();

  Future<void> onBarcodeDetected(String? rawValue) async {
    final code = rawValue?.trim();
    if (code == null || code.isEmpty || _isProcessing) return;
    if (code == _lastScannedCode) return;

    _isProcessing = true;
    _lastScannedCode = code;
    await scannerController.stop();

    try {
      final result = await getIt<ValidateScanUseCase>().call(code);
      if (!mounted) return;

      await result.fold(
        (failure) async {
          _lastScannedCode = null;
          await scannerController.start();
          UIHelper.showAlert(failure.message, type: DialogType.error);
        },
        (validation) async {
          if (validation.isUsed) {
            await _showUsedSheet(validation);
          } else {
            await _showPurchaseSheet(code, validation);
          }
        },
      );
    } catch (e) {
      if (!mounted) return;
      _lastScannedCode = null;
      await scannerController.start();
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      _isProcessing = false;
    }
  }

  Future<void> _showUsedSheet(ScanValidateEntity validation) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => ScanUsedBottomSheet(
        validation: validation,
        onClose: () {
          Navigator.of(sheetContext).pop();
          _resetScanner();
        },
      ),
    );
    _resetScanner();
  }

  Future<void> _showPurchaseSheet(
    String code,
    ScanValidateEntity validation,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (sheetContext) => ValueListenableBuilder<bool>(
        valueListenable: _isSubmittingPurchase,
        builder: (context, isSubmitting, _) {
          return ScanPurchaseDetailsSheet(
            scanCode: code,
            validation: validation,
            isSubmitting: isSubmitting,
            onContinue: (input) => _completeScan(sheetContext, input),
          );
        },
      ),
    );
    _resetScanner();
  }

  Future<void> _completeScan(
    BuildContext sheetContext,
    CompleteScanInput input,
  ) async {
    _isSubmittingPurchase.value = true;
    try {
      final result = await getIt<CompleteScanUseCase>().call(input);
      if (!mounted) return;

      await result.fold(
        (failure) async {
          UIHelper.showAlert(failure.message, type: DialogType.error);
        },
        (completeResult) async {
          if (sheetContext.mounted) {
            Navigator.of(sheetContext).pop();
          }
          ref.invalidate(pointsWalletProvider);
          ref.invalidate(scanHistoryProvider);
          await _showSuccessSheet(completeResult);
        },
      );
    } catch (e) {
      if (!mounted) return;
      UIHelper.showAlert(e.toString(), type: DialogType.error);
    } finally {
      _isSubmittingPurchase.value = false;
    }
  }

  Future<void> _showSuccessSheet(ScanCompleteEntity completeResult) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (sheetContext) => ScanSuccessBottomSheet(
        result: completeResult,
        onDone: () {
          Navigator.of(sheetContext).pop();
          Get.back();
        },
      ),
    );
  }

  Future<void> _resetScanner() async {
    _lastScannedCode = null;
    if (mounted) {
      await scannerController.start();
    }
  }
}
