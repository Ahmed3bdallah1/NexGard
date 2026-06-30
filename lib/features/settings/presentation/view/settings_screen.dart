import 'package:NexGard/core/enum/language.dart';
import 'package:NexGard/core/service/localization_service/localization_service.dart';
import 'package:NexGard/features/settings/presentation/managers/settings_screen_actions_mixin.dart';
import 'package:NexGard/features/settings/presentation/view/widgets/settings_menu_tile.dart';
import 'package:NexGard/features/settings/presentation/view/widgets/settings_screen_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with SettingsScreenActionsMixin<SettingsScreen> {
  final ValueNotifier<int> _settingsRefresh = ValueNotifier(0);

  @override
  ValueNotifier<int> get settingsRefreshNotifier => _settingsRefresh;

  @override
  void dispose() {
    _settingsRefresh.dispose();
    super.dispose();
  }

  String get _languageSubtitle =>
      localeService.isArabic ? Language.arabic.name.tr : Language.english.name.tr;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsScreenHeader(onBack: onBack),
          Expanded(
            child: ValueListenableBuilder<int>(
              valueListenable: _settingsRefresh,
              builder: (context, _, __) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                  children: [
                    SettingsMenuTile(
                      icon: Icons.translate_rounded,
                      title: 'Language'.tr,
                      subtitle: _languageSubtitle,
                      onTap: () => onLanguageTap(context),
                    ),
                    const Gap(12),
                    SettingsMenuTile(
                      icon: Icons.notifications_none_outlined,
                      title: 'Notifications'.tr,
                      subtitle: 'Manage app notifications'.tr,
                      onTap: onNotificationsTap,
                    ),
                    const Gap(12),
                    SettingsMenuTile(
                      icon: Icons.verified_user_outlined,
                      title: 'Privacy and Security'.tr,
                      subtitle: 'Privacy settings'.tr,
                      onTap: () => onPrivacyTap(context),
                    ),
                    const Gap(12),
                    SettingsMenuTile(
                      icon: Icons.help_outline_rounded,
                      title: 'Help and Support'.tr,
                      subtitle: 'Contact support team'.tr,
                      onTap: () => onHelpTap(context),
                    ),
                    const Gap(12),
                    SettingsMenuTile(
                      icon: Icons.person_remove_outlined,
                      title: 'Delete account'.tr,
                      subtitle: 'Permanent account deletion'.tr,
                      titleColor: const Color(0xFFE53935),
                      iconBackgroundColor: const Color(0xFFFDECEA),
                      iconColor: const Color(0xFFE53935),
                      onTap: () => onDeleteAccountTap(context),
                    ),
                    const Gap(12),
                    SettingsMenuTile(
                      icon: Icons.logout_rounded,
                      title: 'Log out'.tr,
                      subtitle: 'Secure logout'.tr,
                      iconBackgroundColor: const Color(0xFFF2F2F2),
                      iconColor: const Color(0xFF212121),
                      onTap: () => onLogoutTap(context),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
