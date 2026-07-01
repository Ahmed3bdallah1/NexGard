import 'package:NexGard/features/scans/presentation/view/scan_history_screen.dart';
import 'package:NexGard/features/products/presentation/view/products_screen.dart';
import 'package:NexGard/features/notifications/presentation/view/notifications_screen.dart';
import 'package:NexGard/features/profile/presentation/view/personal_info_screen.dart';
import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/settings/presentation/managers/settings_screen_actions_mixin.dart';
import 'package:NexGard/ui/ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin MoreScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T>, SettingsScreenActionsMixin<T> {
  void openPersonalInfo() => Get.to(() => const PersonalInfoScreen());

  void openMyPets() {
    ref.read(rootIndex.notifier).setSelectedTab(RootTab.pets);
  }

  void openScanHistory() => Get.to(() => const ScanHistoryScreen());

  void openNotifications() => Get.to(() => const NotificationsScreen());

  void openProductsInfo() => Get.to(() => const ProductsScreen());

  void openHowItWorks() {
    UIHelper.showSnackBar('How It Works coming soon'.tr, context);
  }

  void openFaqs() {
    UIHelper.showSnackBar('FAQs coming soon'.tr, context);
  }

  void openContactSupport() {
    UIHelper.showSnackBar('Contact Support coming soon'.tr, context);
  }

  void openTermsAndConditions() {
    UIHelper.showSnackBar('Terms & Conditions coming soon'.tr, context);
  }
}
