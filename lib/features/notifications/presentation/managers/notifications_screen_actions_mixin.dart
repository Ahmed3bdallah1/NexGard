import 'package:NexGard/features/notifications/domain/entities/notification_entity.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_provider.dart';
import 'package:NexGard/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import '../../domain/use_cases/notifications_use_cases.dart';

mixin NotificationsScreenActionsMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  void onBack() => Get.back();

  Future<void> onReadAll() async {
    final result = await getIt<MarkAllNotificationsReadUseCase>().call();
    result.fold(
      (_) => null,
      (_) => ref.invalidate(notificationsProvider),
    );
  }

  Future<void> onNotificationTap(NotificationEntity notification) async {
    if (notification.isRead) return;
    final result =
        await getIt<MarkNotificationReadUseCase>().call(notification.id);
    result.fold(
      (_) => null,
      (_) => ref.invalidate(notificationsProvider),
    );
  }
}
