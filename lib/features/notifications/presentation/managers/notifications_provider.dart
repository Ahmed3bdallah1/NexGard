import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../main.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/use_cases/notifications_use_cases.dart';

final notificationsProvider =
    FutureProvider.autoDispose<List<NotificationEntity>>((ref) async {
  final result = await getIt<FetchNotificationsUseCase>().call();
  return result.fold((l) => throw l, (r) => r);
});

final unreadNotificationsCountProvider = Provider.autoDispose<int>((ref) {
  return ref.watch(notificationsProvider).maybeWhen(
        data: (items) => items.where((n) => !n.isRead).length,
        orElse: () => 0,
      );
});
