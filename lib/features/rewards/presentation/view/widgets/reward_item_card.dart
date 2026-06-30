import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RewardItemCard extends StatelessWidget {
  const RewardItemCard({
    super.key,
    required this.category,
    required this.title,
    required this.vetName,
    required this.points,
    this.isLocked = false,
    this.onTap,
  });

  final String category;
  final String title;
  final String vetName;
  final int points;
  final bool isLocked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLocked ? null : onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF1A2B4A).withAlpha(179),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withAlpha(15),
            ),
          ),
          child: Row(
            children: [
              _RewardTagIcon(isLocked: isLocked),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      style: AppFont.font10w400White.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const Gap(4),
                    Text(
                      title,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Gap(4),
                    Row(
                      children: [
                        Text(
                          'Redeem your reward from Dr: '.tr,
                          style: AppFont.font10w400White.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                            height: 1.35,
                          ),
                        ),
                        Text(
                          vetName,
                          style: AppFont.font10w400White.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Gap(8),
              _PointsBadge(
                points: points,
                isLocked: isLocked,
              ),
            ],
          ),
        ),
      ),
    );

    if (!isLocked) return content;

    return Opacity(
      opacity: 0.45,
      child: content,
    );
  }
}

class _RewardTagIcon extends StatelessWidget {
  const _RewardTagIcon({required this.isLocked});

  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColor.primary.withAlpha(isLocked ? 51 : 38),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          '%',
          style: AppFont.font16W600NearlyWhite.copyWith(
            color: AppColor.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _PointsBadge extends StatelessWidget {
  const _PointsBadge({
    required this.points,
    required this.isLocked,
  });

  final int points;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1528),
        borderRadius: BorderRadius.circular(20),
      ),
      child: PointsBadgeText(
        points: points,
        showPlus: false,
        style: AppFont.font10w400White.copyWith(
          color: isLocked
              ? const Color(0xFF9098B4)
              : AppColor.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
