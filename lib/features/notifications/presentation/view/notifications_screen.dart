import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_provider.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_screen_actions_mixin.dart';
import 'package:NexGard/features/notifications/presentation/view/widgets/notification_item_card.dart';
import 'package:NexGard/features/notifications/presentation/view/widgets/notifications_screen_header.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/chat_fab.dart';
import 'package:NexGard/ui/shared_widgets/shimmer_effect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen>
    with NotificationsScreenActionsMixin<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    final asyncNotifications = ref.watch(notificationsProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final hasUnread = asyncNotifications.maybeWhen(
      data: (items) => items.any((item) => !item.isRead),
      orElse: () => false,
    );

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
            NotificationsScreenHeader(
              onBack: onBack,
              onReadAll: hasUnread ? onReadAll : null,
              showReadAll: hasUnread,
            ),
            Expanded(
              child: asyncNotifications.customWhen(
                ref: ref,
                refreshable: notificationsProvider.future,
                loading: () => const _NotificationsListShimmer(),
                data: (items) {
                  if (items.isEmpty) {
                    return Center(
                      child: Text(
                        'No notifications yet'.tr,
                        style: AppFont.font14W500Grey2.copyWith(
                          color: Colors.white.withAlpha(179),
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    color: AppColor.primary,
                    backgroundColor: const Color(0xFF1A2B4A),
                    onRefresh: () async =>
                        ref.invalidate(notificationsProvider),
                    child: ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: EdgeInsets.fromLTRB(20, 24, 20, bottomInset + 88),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const Gap(12),
                      itemBuilder: (context, index) {
                        final notification = items[index];
                        return NotificationItemCard(
                          notification: notification,
                          onTap: () => onNotificationTap(notification),
                        );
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

class _NotificationsListShimmer extends StatelessWidget {
  const _NotificationsListShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      itemCount: 4,
      separatorBuilder: (_, __) => const Gap(12),
      itemBuilder: (context, index) {
        return ShimmerEffect(
          enable: true,
          child: Container(
            height: 92,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A).withAlpha(179),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        );
      },
    );
  }
}
