import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/rewards/domain/entities/reward_entity.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RewardItemCard extends StatelessWidget {
  const RewardItemCard({
    super.key,
    required this.reward,
    required this.availablePoints,
    this.onTap,
  });

  final RewardEntity reward;
  final int availablePoints;
  final VoidCallback? onTap;

  bool get isLocked => reward.isLockedForPoints(availablePoints);

  @override
  Widget build(BuildContext context) {
    final category = reward.description?.trim();
    final vetName = reward.primaryClinicName;

    final content = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLocked ? () {} : onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: AppColor.primaryGradient,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withAlpha(15),
            ),
          ),
          child: Row(
            children: [
              _RewardTagIcon(isLocked: isLocked),
              const Gap(20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (category != null && category.isNotEmpty) ...[
                      Text(
                        category,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppFont.font10w400White.copyWith(
                          color: const Color(0xFF9098B4),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Gap(4),
                    ],
                    Text(
                      reward.title,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (vetName != null && vetName.isNotEmpty) ...[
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
                          Flexible(
                            child: Text(
                              vetName,
                              style: AppFont.font10w400White.copyWith(
                                color: const Color(0xFF9098B4),
                                fontWeight: FontWeight.w400,
                                height: 1.35,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (isLocked) ...[
                      const Gap(4),
                      Text(
                        'You do not have enough points to redeem this reward.'
                            .tr,
                        style: AppFont.font10w400White.copyWith(
                          color: const Color(0xFF9098B4),
                          fontWeight: FontWeight.w400,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const Gap(8),
              _PointsBadge(
                points: reward.requiredPoints,
                isLocked: isLocked,
              ),
            ],
          ),
        ),
      ),
    );

    if (!isLocked) return content;

    return Opacity(
      opacity: 0.55,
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
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColor.primary.withAlpha(51),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          borderRadius: BorderRadius.circular(12),
        ),
        child: SvgPicture.asset(
          "assets/base/discount.svg",
          height: 40,
          width: 40,
        ));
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
          color: isLocked ? const Color(0xFF9098B4) : AppColor.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
