import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_points_card.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/reward_item_card.dart';
import 'package:NexGard/ui/shared_widgets/app_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  static const _navReserve = 110.0;
  static const _mockPoints = 750;
  static const _mockPointsToNext = 250;
  static const _mockNextRewardAt = 1000;
  static const _mockVetName = 'Rana Vet';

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
                child: AppScreenHeader(
                  title: 'Rewards'.tr,
                  subtitle:
                      'Redeem the rewards from the stores we mention to you'
                          .tr,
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
            const SliverToBoxAdapter(child: Gap(16)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      'View Scan History'.tr,
                      style: AppFont.font12W600White.copyWith(
                        color: AppColor.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: Gap(20)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final reward = _mockRewards[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _mockRewards.length - 1 ? 12 : 0,
                      ),
                      child: RewardItemCard(
                        category: reward.categoryKey.tr,
                        title: reward.titleKey.tr,
                        vetName: _mockVetName,
                        points: reward.points,
                        isLocked: reward.isLocked,
                        onTap: () {},
                      ),
                    );
                  },
                  childCount: _mockRewards.length,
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

class _MockReward {
  const _MockReward({
    required this.categoryKey,
    required this.titleKey,
    required this.points,
    this.isLocked = false,
  });

  final String categoryKey;
  final String titleKey;
  final int points;
  final bool isLocked;
}

const _mockRewards = [
  _MockReward(
    categoryKey: 'Discount on Next',
    titleKey: 'NexGard Pack',
    points: 120,
  ),
  _MockReward(
    categoryKey: 'Discount on Next',
    titleKey: 'NexGard Pack',
    points: 120,
  ),
  _MockReward(
    categoryKey: 'Discount on Next',
    titleKey: 'NexGard Pack',
    points: 400,
    isLocked: true,
  ),
];
