import 'package:NexGard/features/profile/presentation/view/personal_info_screen.dart';
import 'package:NexGard/features/settings/presentation/view/settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

mixin ProfileScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void openPersonalInfo() => Get.to(() => const PersonalInfoScreen());

  void openSettings() => Get.to(() => const SettingsScreen());
}
