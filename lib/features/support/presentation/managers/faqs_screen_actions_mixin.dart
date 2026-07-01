import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin FaqsScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();
}
