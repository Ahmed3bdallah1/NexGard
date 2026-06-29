import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/features/profile/presentation/managers/profile_screen_actions_mixin.dart';
import 'package:NexGard/features/profile/presentation/view/widgets/profile_header.dart';
import 'package:NexGard/features/profile/presentation/view/widgets/profile_menu_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with ProfileScreenActionsMixin<ProfileScreen> {
  static const _pageBg = Color(0xFFF5F6F8);
  static const _navReserve = 88.0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ColoredBox(
      color: _pageBg,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ProfileHeader(
              user: user,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                ProfileMenuCard(
                  icon: Icons.person_outline_rounded,
                  title: 'Personal info'.tr,
                  subtitle: 'Name, identity, phone, age'.tr,
                  onTap: openPersonalInfo,
                ),
                const Gap(12),
                ProfileMenuCard(
                  icon: Icons.settings_outlined,
                  title: 'Settings'.tr,
                  subtitle: 'Language, notifications, privacy'.tr,
                  onTap: openSettings,
                ),
                Gap(_navReserve + bottomInset + 8),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
