import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_activity_item.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_header.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_points_card.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_quick_actions.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _navReserve = 110.0;

  static const _mockUserName = 'Rana Essawi';
  static const _mockPoints = 750;
  static const _mockPointsToNext = 250;
  static const _mockNextRewardAt = 1000;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverToBoxAdapter(
                child: HomeHeader(
                  userName: _mockUserName,
                  hasUnreadNotifications: true,
                  onNotificationTap: () {},
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(24)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: const SliverToBoxAdapter(
                child: HomePointsCard(
                  points: _mockPoints,
                  pointsToNextReward: _mockPointsToNext,
                  nextRewardThreshold: _mockNextRewardAt,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(20)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: CustomFilledButton(
                  height: 54,
                  radius: 12,
                  isValid: true,
                  onPressed: () {},
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        AppAssets.scan,
                        width: 22,
                        height: 22,
                      ),
                      const Gap(10),
                      Text(
                        'Scan Product'.tr,
                        style: AppFont.font16W600NearlyWhite.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(28)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: HomeQuickActions(
                  actions: [
                    HomeQuickActionItem(
                      label: 'My Pets'.tr,
                      iconAsset: AppAssets.navPetOutlined,
                      onTap: () {},
                    ),
                    HomeQuickActionItem(
                      label: 'Rewards'.tr,
                      iconAsset: AppAssets.homeGift,
                      onTap: () {},
                    ),
                    HomeQuickActionItem(
                      label: 'History'.tr,
                      iconAsset: AppAssets.homeHistory,
                      onTap: () {},
                    ),
                    HomeQuickActionItem(
                      label: 'FAQs'.tr,
                      iconAsset: AppAssets.homeFaq,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(28)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Recently Activity'.tr,
                  style: AppFont.font16W600NearlyWhite.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(14)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final activity = _mockActivities[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _mockActivities.length - 1 ? 12 : 0,
                      ),
                      child: HomeActivityItem(
                        title: activity.titleKey.tr,
                        date: activity.date,
                        doctorName: _mockUserName,
                        points: activity.points,
                        imageAsset: activity.imageAsset,
                      ),
                    );
                  },
                  childCount: _mockActivities.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Gap(bottomInset + _navReserve + 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _MockActivity {
  const _MockActivity({
    required this.titleKey,
    required this.date,
    required this.points,
    required this.imageAsset,
  });

  final String titleKey;
  final String date;
  final int points;
  final String imageAsset;
}

const _mockActivities = [
  _MockActivity(
    titleKey: 'Product Scanned',
    date: '11 May 2026',
    points: 120,
    imageAsset: AppAssets.homeIcon1,
  ),
];
