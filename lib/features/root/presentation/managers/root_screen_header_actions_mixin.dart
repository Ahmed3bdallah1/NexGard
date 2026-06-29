import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import '../../../notifications/presentation/view/notifications_screen.dart';

mixin RootScreenHeaderActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void openNotifications() {
    Get.to(() => const NotificationsScreen());
  }
}
