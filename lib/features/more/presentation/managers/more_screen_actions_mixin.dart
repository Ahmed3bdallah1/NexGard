import 'package:NexGard/features/more/presentation/view/how_it_works_screen.dart';
import 'package:NexGard/features/scans/presentation/view/scan_history_screen.dart';
import 'package:NexGard/features/support/presentation/managers/support_navigation.dart';
import 'package:NexGard/features/products/presentation/view/products_screen.dart';
import 'package:NexGard/features/notifications/presentation/view/notifications_screen.dart';
import 'package:NexGard/features/profile/presentation/view/personal_info_screen.dart';
import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/settings/presentation/managers/settings_screen_actions_mixin.dart';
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

  void openSupportTicketsScreen() => openSupportTickets();

  void openProductsInfo() => Get.to(() => const ProductsScreen());

  void openHowItWorks() => Get.to(() => const HowItWorksScreen());

  void openFaqs() => openFaqsScreen();

  void openContactSupport() => openSupportTickets();

  void openTermsAndConditions() => openTermsAndConditionsScreen();
}
