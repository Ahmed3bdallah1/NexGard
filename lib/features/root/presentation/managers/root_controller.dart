import 'package:flutter_riverpod/flutter_riverpod.dart';

class RootController extends StateNotifier<int> {
  RootController() : super(0);

  Map<String, dynamic>? args;

  bool isSelectedIndex(int index) => state == index;

  RootTab get selectedTab => RootTab.values[state.clamp(0, RootTab.values.length - 1)];

  void goHome() => state = RootTab.home.index;

  void reset() => state = RootTab.home.index;

  void setSelectedIndex(int index, {Map<String, dynamic>? args}) {
    if (state == index) {
      state = -1;
    }
    this.args = args;
    state = index;
  }

  void setSelectedTab(RootTab tab, {Map<String, dynamic>? args}) {
    setSelectedIndex(tab.index, args: args);
  }
}

enum RootTab {
  home,
  bookings,
  records,
  profile,
}
