import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin ScanHistoryScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();
}
