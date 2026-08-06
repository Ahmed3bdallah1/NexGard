import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/service/auth_service.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_header.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_points_card.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_quick_actions.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_provider.dart';
import 'package:NexGard/features/points/presentation/managers/points_provider.dart';
import 'package:NexGard/features/profile/presentation/utils/profile_display.dart';
import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/scans/presentation/managers/scan_history_provider.dart';
import 'package:NexGard/features/support/presentation/managers/support_navigation.dart';
import 'package:NexGard/features/scans/presentation/view/scan_history_screen.dart';
import 'package:NexGard/features/scans/presentation/view/scan_screen.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_history_item_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/error_widget.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _navReserve = 110.0;
  static const _recentHistoryLimit = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final walletAsync = ref.watch(pointsWalletProvider);
    final historyAsync = ref.watch(scanHistoryProvider);
    final user = ref.watch(userProvider) ?? dataManager.getUser();
    final userName = profileDisplayName(user);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: const ChatFab(),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColor.primary,
          backgroundColor: const Color(0xFF1A2B4A),
          onRefresh: () async {
            ref.invalidate(pointsWalletProvider);
            ref.invalidate(scanHistoryProvider);
            ref.invalidate(notificationsProvider);
            await Future.wait([
              ref.read(pointsWalletProvider.future),
              ref.read(scanHistoryProvider.future),
              ref.read(notificationsProvider.future),
            ]);
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              sliver: SliverToBoxAdapter(
                child: HomeHeader(userName: userName),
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
            const SliverToBoxAdapter(child: Gap(20)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: CustomFilledButton(
                  height: 54,
                  radius: 12,
                  isValid: true,
                  onPressed: () => Get.to(() => const ScanScreen()),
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
                      onTap: () => ref
                          .read(rootIndex.notifier)
                          .setSelectedTab(RootTab.pets),
                    ),
                    HomeQuickActionItem(
                      label: 'Rewards'.tr,
                      iconAsset: AppAssets.homeGift,
                      onTap: () => ref
                          .read(rootIndex.notifier)
                          .setSelectedTab(RootTab.rewards),
                    ),
                    HomeQuickActionItem(
                      label: 'Scan History'.tr,
                      iconAsset: AppAssets.homeHistory,
                      onTap: () => Get.to(() => const ScanHistoryScreen()),
                    ),
                    HomeQuickActionItem(
                      label: 'FAQs'.tr,
                      iconAsset: AppAssets.homeFaq,
                      onTap: openFaqsScreen,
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
            historyAsync.customWhen(
              ref: ref,
              refreshable: scanHistoryProvider.future,
              skipLoadingOnRefresh: true,
              loading: () => const SliverToBoxAdapter(
                child: _RecentActivityShimmer(),
              ),
              error: (err, trace) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverToBoxAdapter(
                  child: CustomErrorWidget(
                    stackTrace: trace,
                    object: err,
                    onRetry: () => ref.refresh(scanHistoryProvider.future),
                  ),
                ),
              ),
              data: (page) {
                final items = page.items.take(_recentHistoryLimit).toList();
                if (items.isEmpty) {
                  return SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        'No scan history found'.tr,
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
                        return Padding(
                          padding: EdgeInsets.only(
                            bottom: index < items.length - 1 ? 12 : 0,
                          ),
                          child: ScanHistoryItemCard(item: items[index]),
                        );
                      },
                      childCount: items.length,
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

class _RecentActivityShimmer extends StatelessWidget {
  const _RecentActivityShimmer();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: ShimmerEffect(
        enable: true,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B4A),
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
