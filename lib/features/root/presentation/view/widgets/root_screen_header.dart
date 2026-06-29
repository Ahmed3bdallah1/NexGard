import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../../config/app_font.dart';
import '../../../../../core/service/auth_service.dart';
import '../../../../../gen/assets.gen.dart';
import '../../../../../models/user_model.dart';
import '../../../../../ui/shared_widgets/custom_image_circle.dart';
import '../../../../notifications/presentation/managers/notifications_provider.dart';
import '../../managers/root_screen_header_actions_mixin.dart';

class RootScreenHeader extends ConsumerStatefulWidget {
  const RootScreenHeader({super.key});

  @override
  ConsumerState<RootScreenHeader> createState() => _RootScreenHeaderState();
}

class _RootScreenHeaderState extends ConsumerState<RootScreenHeader>
    with RootScreenHeaderActionsMixin<RootScreenHeader> {
  String _greetingName(UserModel? user) {
    final raw = user?.fullName ?? '';
    if (raw.isEmpty) return 'Guest'.tr;
    final parts = raw.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty ? parts.first : raw;
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;
    final user = ref.watch(userProvider);
    final unreadCount = ref.watch(unreadNotificationsCountProvider);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPad + 12, 20, 20),
      decoration: const BoxDecoration(
        color: Color(0xFFD0ECE3),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomImageCircle(
            image: user?.avatarUrl ?? Assets.base.personal.path,
            radius: 26,
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${'Hello'.tr} ${_greetingName(user)}',
                  style: AppFont.font24w600Black.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  'Medical care at your fingertips'.tr,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: const Color(0xFF5C6366),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 40,
            ),
            onPressed: openNotifications,
            icon: Badge(
              isLabelVisible: unreadCount > 0,
              label: Text(
                unreadCount > 9 ? '9+' : '$unreadCount',
                style: AppFont.font10w400White,
              ),
              backgroundColor: const Color(0xFFE53935),
              child: const Icon(
                Icons.notifications_none_outlined,
                color: Color(0xFF212121),
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
