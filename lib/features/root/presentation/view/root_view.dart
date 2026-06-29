import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/home/presentation/view/home_screen.dart';
import 'package:NexGard/features/profile/presentation/view/profile_screen.dart';
import 'package:NexGard/features/root/presentation/managers/root_controller.dart';
import 'package:NexGard/features/root/presentation/managers/root_provider.dart';
import 'package:NexGard/features/root/presentation/managers/root_view_actions_mixin.dart';
import 'package:NexGard/features/root/presentation/utils/root_nav_items.dart';
import 'package:NexGard/features/root/presentation/view/widgets/team_up_bottom_nav_bar.dart';
import 'package:NexGard/packages/flutter_close_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RootView extends ConsumerStatefulWidget {
  const RootView({super.key});

  @override
  ConsumerState<RootView> createState() => _RootViewState();
}

class _RootViewState extends ConsumerState<RootView>
    with RootViewActionsMixin<RootView> {
  static const _navActive = Color(0xFF3D8B71);
  static const _navInactive = Color(0xFF999999);
  static const _tabCount = 4;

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
        backgroundColor: Colors.white,
        bottomNavigationBar: hideNavBar
            ? null
            : TeamUpBottomNavBar(
                labelTextStyle: AppFont.font14W500Black,
                barHeight: 90,
                horizontalPadding: 10,
                selectedIndex: selectedIndex,
                itemPadding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                onTap: controller.setSelectedIndex,
                items: buildRootNavBarItems(),
                activeColor: _navActive,
                inactiveColor: _navInactive,
                backgroundColor: Colors.white,
              ),
        body: SizedBox.expand(
          child: IndexedStack(
            index: selectedIndex,
            children: const [
              HomeScreen(),
              SizedBox(),
              SizedBox(),
              ProfileScreen(),
            ],
          ),
        ),
      ),
    );
  }
}
