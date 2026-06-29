import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

mixin RootViewActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onExitCloseFailed({
    required int selectedIndex,
    required RootController controller,
  }) {
    if (selectedIndex != RootTab.home.index) {
      controller.reset();
      return;
    }
    Fluttertoast.showToast(
      msg: 'Press again to exit'.tr,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }
}
