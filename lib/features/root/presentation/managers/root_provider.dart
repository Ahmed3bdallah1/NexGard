import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'root_controller.dart';

final hideNavBarProvider = StateProvider.autoDispose<bool>((ref) => false);

final homeViewIndex = StateProvider<int>((ref) => 0);

final rootIndex = StateNotifierProvider.autoDispose<RootController, int>((ref) {
  ref.listenSelf((previous, next) {
    ref.invalidate(hideNavBarProvider);
  });
  return RootController();
});
