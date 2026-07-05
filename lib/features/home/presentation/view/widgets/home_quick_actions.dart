import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeQuickActionItem {
  const HomeQuickActionItem({
    required this.label,
    required this.iconAsset,
    this.onTap,
  });

  final String label;
  final String iconAsset;
  final VoidCallback? onTap;
}

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({
    super.key,
    required this.actions,
  });

  final List<HomeQuickActionItem> actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Quick Actions'.tr,
          style: AppFont.font16W600NearlyWhite.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const Gap(14),
        Row(
          children: [
            for (var i = 0; i < actions.length; i++) ...[
              if (i > 0) const Gap(10),
              Expanded(
                child: _QuickActionTile(item: actions[i]),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({required this.item});

  final HomeQuickActionItem item;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: item.onTap,
          borderRadius: BorderRadius.circular(14),
          splashFactory: InkRipple.splashFactory,
          splashColor: Colors.white.withAlpha(20),
          highlightColor: Colors.white.withAlpha(13),
          child: Ink(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2B4A).withAlpha(153),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.white.withAlpha(15),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  item.iconAsset,
                  width: 28,
                  height: 28,
                  colorFilter: const ColorFilter.mode(
                    AppColor.primary,
                    BlendMode.srcIn,
                  )
                ),
                const Gap(10),
                Text(
                  item.label,
                  style: AppFont.font10w400White.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
