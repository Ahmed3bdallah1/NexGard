import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/scans/presentation/view/scan_history_screen.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_points_card.dart';
import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/rewards/presentation/managers/rewards_provider.dart';
import 'package:NexGard/features/rewards/presentation/view/reward_detail_screen.dart';
import 'package:NexGard/features/rewards/presentation/view/widgets/reward_item_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/app_screen_header.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RewardsScreen extends ConsumerWidget {
  const RewardsScreen({super.key});

  static const _navReserve = 110.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final walletAsync = ref.watch(pointsWalletProvider);
    final rewardsAsync = ref.watch(rewardsProvider);
    final availablePoints = walletAsync.maybeWhen(
      data: (wallet) => wallet.availablePoints,
      orElse: () => 0,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColor.primary,
          backgroundColor: const Color(0xFF1A2B4A),
          onRefresh: () async {
            ref.invalidate(pointsWalletProvider);
            ref.invalidate(rewardsProvider);
            await Future.wait([
              ref.read(pointsWalletProvider.future),
              ref.read(rewardsProvider.future),
            ]);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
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
                sliver: SliverToBoxAdapter(
                  child: walletAsync.customWhen(
                    ref: ref,
                    refreshable: pointsWalletProvider.future,
                    loading: () => const HomePointsCardShimmer(),
                    data: (wallet) => HomePointsCard(wallet: wallet),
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
                      onTap: () => Get.to(() => const ScanHistoryScreen()),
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
              rewardsAsync.customWhen(
                ref: ref,
                refreshable: rewardsProvider.future,
                loading: () => const SliverToBoxAdapter(
                  child: _RewardsListShimmer(),
                ),
                data: (page) {
                  if (page.rewards.isEmpty) {
                    return SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'No rewards found'.tr,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: Colors.white.withAlpha(179),
                          ),
                        ),
                      ),
                    );
                  }

                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final reward = page.rewards[index];
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index < page.rewards.length - 1 ? 12 : 0,
                            ),
                            child: RewardItemCard(
                              reward: reward,
                              availablePoints: availablePoints,
                              onTap: () => Get.to(
                                () => RewardDetailScreen(reward: reward),
                              ),
                            ),
                          );
                        },
                        childCount: page.rewards.length,
                      ),
                    ),
                  );
                },
              ),
              SliverToBoxAdapter(
                child: Gap(bottomInset + _navReserve + 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RewardsListShimmer extends StatelessWidget {
  const _RewardsListShimmer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.only(bottom: index < 2 ? 12 : 0),
            child: ShimmerEffect(
              enable: true,
              child: Container(
                height: 92,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2B4A),
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
