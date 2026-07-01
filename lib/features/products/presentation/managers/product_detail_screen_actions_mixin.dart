import 'package:NexGard/features/scans/presentation/view/scan_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin ProductDetailScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();

  void onScanPack() => Get.to(() => const ScanScreen());
}
