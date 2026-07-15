import 'package:NexGard/core/service/local_data_manager.dart';
import 'package:NexGard/core/service/user_socket_service.dart';
import 'package:NexGard/features/home/presentation/view/home_screen.dart';
import 'package:NexGard/features/pets/presentation/view/pets_screen.dart';
import 'package:NexGard/features/more/presentation/view/more_screen.dart';
import 'package:NexGard/features/rewards/presentation/view/rewards_screen.dart';
import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/root/presentation/managers/root_view_actions_mixin.dart';
import 'package:NexGard/features/root/presentation/utils/root_nav_items.dart';
import 'package:NexGard/features/root/presentation/view/widgets/nexgard_bottom_nav_bar.dart';
import 'package:NexGard/packages/flutter_close_app.dart';
import 'package:NexGard/features/scans/presentation/view/scan_screen.dart';
import 'package:NexGard/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

class RootView extends ConsumerStatefulWidget {
  const RootView({super.key});

  @override
  ConsumerState<RootView> createState() => _RootViewState();
}

class _RootViewState extends ConsumerState<RootView>
    with RootViewActionsMixin<RootView> {
  static const _tabCount = 4;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = dataManager.getToken();
      if (token != null && token.isNotEmpty) {
        getIt<UserSocketService>().connect(token);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rawIndex = ref.watch(rootIndex);
    final selectedIndex =
        rawIndex >= 0 && rawIndex < _tabCount ? rawIndex : RootTab.home.index;
    final controller = ref.read(rootIndex.notifier);
    final hideNavBar = ref.watch(hideNavBarProvider);

    return FlutterCloseAppPage(
      condition: selectedIndex == RootTab.home.index,
      onCloseFailed: () => onExitCloseFailed(
        selectedIndex: selectedIndex,
        controller: controller,
      ),
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.transparent,
        bottomNavigationBar: hideNavBar
            ? null
            : NexGardBottomNavBar(
                selectedTabIndex: selectedIndex,
                onTabSelected: controller.setSelectedIndex,
                onScanTap: () => onScanTap(context),
                items: buildRootNavBarItems(),
              ),
        body: SizedBox.expand(
          child: IndexedStack(
            index: selectedIndex,
            children: const [
              HomeScreen(),
              PetsScreen(),
              RewardsScreen(),
              MoreScreen(),
            ],
          ),
        ),
      ),
    );
  }

  void onScanTap(BuildContext context) {
    Get.to(() => const ScanScreen());
  }
}
