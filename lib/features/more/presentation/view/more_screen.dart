import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/core/enum/language.dart';
import 'package:NexGard/core/service/localization_service/localization_service.dart';
import 'package:NexGard/features/support/presentation/managers/support_navigation.dart';
import 'package:NexGard/features/more/presentation/managers/more_screen_actions_mixin.dart';
import 'package:NexGard/features/more/presentation/view/widgets/more_menu_item.dart';
import 'package:NexGard/features/more/presentation/view/widgets/more_menu_section.dart';
import 'package:NexGard/features/more/presentation/view/widgets/more_screen_header.dart';
import 'package:NexGard/features/settings/presentation/managers/settings_screen_actions_mixin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class MoreScreen extends ConsumerStatefulWidget {
  const MoreScreen({super.key});

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen>
    with SettingsScreenActionsMixin<MoreScreen>, MoreScreenActionsMixin<MoreScreen> {
  static const _navReserve = 110.0;

  final ValueNotifier<int> _settingsRefresh = ValueNotifier(0);

  @override
  ValueNotifier<int> get settingsRefreshNotifier => _settingsRefresh;

  @override
  void dispose() {
    _settingsRefresh.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            sliver: SliverToBoxAdapter(
              child: const MoreScreenHeader(),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(24)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: ValueListenableBuilder<int>(
                valueListenable: _settingsRefresh,
                builder: (context, _, __) {
                  final languageSubtitle = localeService.isArabic
                      ? Language.arabic.name.tr
                      : Language.english.name.tr;

                  return MoreMenuSection(
                    title: 'Account'.tr,
                    children: [
                      MoreMenuItem(
                        title: 'Personal information'.tr,
                        subtitle: 'Manage your personal information.'.tr,
                        leading: MoreMenuIcon(
                          child: Icon(
                            Icons.person_outline_rounded,
                            color: AppColor.primary,
                            size: 22,
                          ),
                        ),
                        onTap: openPersonalInfo,
                      ),
                      MoreMenuItem(
                        title: 'Language'.tr,
                        subtitle: languageSubtitle,
                        leading: MoreMenuIcon(
                          child: Icon(
                            Icons.translate_rounded,
                            color: AppColor.primary,
                            size: 22,
                          ),
                        ),
                        onTap: () => onLanguageTap(context),
                      ),
                      MoreMenuItem(
                        title: 'My Pets'.tr,
                        subtitle: 'View and update your Pet profiles.'.tr,
                        leading: MoreMenuIcon(
                          child: SvgPicture.asset(
                            AppAssets.navPetOutlined,
                            width: 22,
                            height: 22,
                            colorFilter: const ColorFilter.mode(
                              AppColor.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onTap: openMyPets,
                      ),
                      MoreMenuItem(
                        title: 'Scan History'.tr,
                        subtitle: 'Track all your scanned products.'.tr,
                        leading: MoreMenuIcon(
                          child: SvgPicture.asset(
                            AppAssets.scan,
                            width: 22,
                            height: 22,
                            colorFilter: const ColorFilter.mode(
                              AppColor.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onTap: openScanHistory,
                      ),
                      MoreMenuItem(
                        title: 'Notifications'.tr,
                        subtitle: 'Manage your app alerts.'.tr,
                        leading: MoreMenuIcon(
                          child: SvgPicture.asset(
                            AppAssets.notification,
                            width: 22,
                            height: 22,
                            colorFilter: const ColorFilter.mode(
                              AppColor.primary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        onTap: openNotifications,
                        showDivider: false,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(24)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: MoreMenuSection(
                title: 'NexGard'.tr,
                children: [
                  MoreMenuItem(
                    title: 'Products Info'.tr,
                    subtitle: 'Learn more about NexGard products.'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.info_outline_rounded,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: openProductsInfo,
                  ),
                  MoreMenuItem(
                    title: 'How It Works'.tr,
                    subtitle: 'Understand how to scan and earn.'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.info_outline_rounded,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: openHowItWorks,
                  ),
                  MoreMenuItem(
                    title: 'FAQs'.tr,
                    subtitle: 'Find answers to common questions.'.tr,
                    leading: MoreMenuIcon(
                      child: SvgPicture.asset(
                        AppAssets.homeFaq,
                        width: 22,
                        height: 22,
                      ),
                    ),
                    onTap: openFaqs,
                    showDivider: false,
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(24)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: MoreMenuSection(
                title: 'Support'.tr,
                children: [
                  MoreMenuItem(
                    title: 'Contact Support'.tr,
                    subtitle: 'Get help from our support team.'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.headset_mic_outlined,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: openContactSupport,
                  ),
                  MoreMenuItem(
                    title: 'Privacy Policy'.tr,
                    subtitle: 'Read how we handle your data.'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.privacy_tip_outlined,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: openPrivacyPolicyScreen,
                  ),
                  MoreMenuItem(
                    title: 'Terms & Conditions'.tr,
                    subtitle: 'Read the app usage rules.'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.info_outline_rounded,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: openTermsAndConditions,
                  ),
                  MoreMenuItem(
                    title: 'Delete Account'.tr,
                    leading: MoreMenuIcon(
                      backgroundColor: AppColor.primary.withAlpha(51),
                      child: Icon(
                        Icons.delete_outline_rounded,
                        color: AppColor.danger,
                        size: 22,
                      ),
                    ),
                    onTap: () => onDeleteAccountTap(context),
                  ),
                  MoreMenuItem(
                    title: 'Logout'.tr,
                    leading: MoreMenuIcon(
                      child: Icon(
                        Icons.logout_rounded,
                        color: AppColor.primary,
                        size: 22,
                      ),
                    ),
                    onTap: () => onLogoutTap(context),
                    showDivider: false,
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Gap(bottomInset + _navReserve + 16),
          ),
        ],
      ),
    );
  }
}
