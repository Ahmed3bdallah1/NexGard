import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/home/presentation/managers/home_provider.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_banner_carousel.dart';
import 'package:NexGard/features/home/presentation/view/widgets/home_search_bar.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  static const _navReserve = 88.0;

  @override
  Widget build(BuildContext context) {
    final asyncServices = ref.watch(servicesProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ColoredBox(
      color: Colors.white,
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(),
          const SliverToBoxAdapter(child: Gap(16)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: HomeSearchBar(onTap: (){}),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(20)),
          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: HomeBannerCarousel(),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(24)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Quick Actions'.tr,
                style: AppFont.font14W500Grey2.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF212121),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Gap(14)),
          // SliverPadding(
          //   padding: const EdgeInsets.symmetric(horizontal: 20),
          //   sliver: SliverToBoxAdapter(
          //     child: asyncServices.customWhen(
          //       ref: ref,
          //       refreshable: servicesProvider.future,
          //       data: (services) => QuickActionsSection(
          //         services: services,
          //         onServiceTap: onQuickActionTap,
          //       ),
          //       loading: () => const QuickActionsShimmer(),
          //     ),
          //   ),
          // ),
          const SliverToBoxAdapter(child: Gap(28)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: Text(
                'My upcoming appointments'.tr,
                style: AppFont.font24w600Black.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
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
