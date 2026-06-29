import 'package:NexGard/core/helpers/time_ago_ar.dart';
import 'package:NexGard/features/notifications/domain/entities/notification_entity.dart';
import 'package:NexGard/features/notifications/presentation/managers/notifications_provider.dart';
import 'package:NexGard/helper/responsive.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/use_cases/notifications_use_cases.dart';

const Color _kHeaderBg = Color(0xFFD0ECE3);
const Color _kBellColor = Color(0xFF3C9070);

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  TextStyle _t({
    double size = 14,
    FontWeight weight = FontWeight.w500,
    Color color = const Color(0xFF212121),
  }) {
    return GoogleFonts.tajawal(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.35,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    responsiveInit(context);
    final asyncNotifications = ref.watch(notificationsProvider);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                8.w,
                MediaQuery.paddingOf(context).top + 8.h,
                16.w,
                16.h,
              ),
              decoration: const BoxDecoration(
                color: _kHeaderBg,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: const Color(0xFF212121),
                  ),
                  Expanded(
                    child: Text(
                      'الإشعارات',
                      textAlign: TextAlign.center,
                      style: _t(size: 18, weight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: asyncNotifications.customWhen(
                ref: ref,
                refreshable: notificationsProvider.future,
                data: (items) {
                  if (items.isEmpty) {
                    return Center(
                      child: Text(
                        'لا توجد إشعارات حالياً',
                        style: _t(color: const Color(0xFF757575)),
                      ),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async =>
                        ref.invalidate(notificationsProvider),
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 24.h),
                      itemCount: items.length,
                      separatorBuilder: (_, __) => Gap(12.h),
                      itemBuilder: (context, index) {
                        return _NotificationCard(
                          notification: items[index],
                          onTap: () async {
                            if (!items[index].isRead) {
                              await getIt<MarkNotificationReadUseCase>()
                                  .call(items[index].id);
                              ref.invalidate(notificationsProvider);
                            }
                          },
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

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  final NotificationEntity notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;

    return Material(
      color: isUnread ? const Color(0xFFE8F5F0) : const Color(0xFFF5F6F8),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _kBellColor.withValues(alpha: isUnread ? 0.2 : 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: _kBellColor,
                  size: 24,
                ),
              ),
              Gap(12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: GoogleFonts.tajawal(
                              fontSize: 15,
                              fontWeight:
                                  isUnread ? FontWeight.w800 : FontWeight.w700,
                              color: const Color(0xFF212121),
                            ),
                          ),
                        ),
                        if (isUnread) ...[
                          Gap(8.w),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: _kBellColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                    Gap(6.h),
                    Text(
                      notification.body,
                      style: GoogleFonts.tajawal(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF5C6366),
                        height: 1.4,
                      ),
                    ),
                    Gap(8.h),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 14,
                          color: Colors.grey.shade500,
                        ),
                        Gap(4.w),
                        Text(
                          timeAgoAr(notification.createdAt),
                          style: GoogleFonts.tajawal(
                            fontSize: 12,
                            color: const Color(0xFF9CA3AF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
