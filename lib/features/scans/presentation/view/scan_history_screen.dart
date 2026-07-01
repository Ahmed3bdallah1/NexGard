import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/products/presentation/view/widgets/products_screen_header.dart';
import 'package:NexGard/features/scans/presentation/managers/scan_history_provider.dart';
import 'package:NexGard/features/scans/presentation/managers/scan_history_screen_actions_mixin.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_history_item_card.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ScanHistoryScreen extends ConsumerStatefulWidget {
  const ScanHistoryScreen({super.key});

  @override
  ConsumerState<ScanHistoryScreen> createState() => _ScanHistoryScreenState();
}

class _ScanHistoryScreenState extends ConsumerState<ScanHistoryScreen>
    with ScanHistoryScreenActionsMixin<ScanHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(scanHistoryProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(bottom: bottomInset + 12),
        child: ChatFab(onTap: () {}),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Column(
          children: [
            ProductsScreenHeader(
              title: 'Scan History',
              onBack: onBack,
            ),
            Expanded(
              child: historyAsync.customWhen(
                ref: ref,
                refreshable: scanHistoryProvider.future,
                loading: () => const _ScanHistoryListShimmer(),
                data: (page) {
                  if (page.items.isEmpty) {
                    return Center(
                      child: Text(
                        'No scan history found'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: const Color(0xFF1A2B4A),
                    onRefresh: () async {
                      ref.invalidate(scanHistoryProvider);
                      await ref.read(scanHistoryProvider.future);
                    },
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding:
                          EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
                      itemCount: page.items.length,
                      separatorBuilder: (_, __) => const Gap(12),
                      itemBuilder: (context, index) {
                        return ScanHistoryItemCard(item: page.items[index]);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScanHistoryListShimmer extends StatelessWidget {
  const _ScanHistoryListShimmer();

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
      itemCount: 4,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (context, index) {
        return ShimmerEffect(
          enable: true,
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        );
      },
    );
  }
}
