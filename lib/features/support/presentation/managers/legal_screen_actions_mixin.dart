import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin LegalScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();
}
