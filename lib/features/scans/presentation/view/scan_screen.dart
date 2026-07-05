import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/scans/presentation/managers/scan_screen_actions_mixin.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scanner_overlay_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen>
    with ScanScreenActionsMixin<ScanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
              child: Row(
                children: [
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onBack,
                      borderRadius: BorderRadius.circular(24),
                      splashFactory: InkRipple.splashFactory,
                      splashColor: Colors.white.withAlpha(26),
                      highlightColor: Colors.white.withAlpha(13),
                      child: const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Scan Product'.tr,
                      textAlign: TextAlign.center,
                      style: AppFont.font16W600NearlyWhite.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(width: 36),
                ],
              ),
            ),
            const Gap(12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Point your camera at the product QR code'.tr,
                textAlign: TextAlign.center,
                style: AppFont.font14W500Grey2.copyWith(
                  color: Colors.white.withAlpha(179),
                ),
              ),
            ),
            const Gap(16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final size = constraints.biggest;
                      final scanRect = Rect.fromLTWH(
                        0,
                        0,
                        size.width,
                        size.height,
                      );

                      return MobileScanner(
                        controller: scannerController,
                        scanWindow: scanRect,
                        overlayBuilder: (context, overlayConstraints) {
                          final overlaySize = overlayConstraints.biggest;
                          return CustomPaint(
                            size: overlaySize,
                            painter: ScannerOverlayPainter(
                              rect: scanRect,
                              borderColor: AppColor.primary,
                              borderWidth: 2,
                              borderRadius: 16,
                            ),
                          );
                        },
                        placeholderBuilder: (context) {
                          return Center(
                            child: Text(
                              'Camera permission denied'.tr,
                              style: AppFont.font14W500Grey2.copyWith(
                                color: Colors.white.withAlpha(179),
                              ),
                            ),
                          );
                        },
                        onDetect: (capture) {
                          final code =
                              capture.barcodes.firstOrNull?.rawValue;
                          onBarcodeDetected(code);
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
            const Gap(200)
          ],
        ),
      ),
    );
  }
}
