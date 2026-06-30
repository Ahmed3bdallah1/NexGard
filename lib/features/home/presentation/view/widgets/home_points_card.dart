import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';

class HomePointsCard extends StatelessWidget {
  const HomePointsCard({
    super.key,
    required this.points,
    required this.pointsToNextReward,
    required this.nextRewardThreshold,
  });

  final int points;
  final int pointsToNextReward;
  final int nextRewardThreshold;

  double get _progress =>
      (points / nextRewardThreshold).clamp(0.0, 1.0).toDouble();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A).withAlpha(204),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withAlpha(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your Points'.tr,
                  style: AppFont.font12W600White.copyWith(
                    color: AppColor.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SvgPicture.asset(
                AppAssets.homeGift,
                width: 35,
                height: 35,
              ),
            ],
          ),
          const Gap(8),
          Text(
            '$points',
            style: AppFont.font24w600White.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
          const Gap(12),
          LocalizedNumberText(
            value: '$pointsToNextReward',
            beforeKey: 'pts_to_next_reward_before',
            afterKey: 'pts_to_next_reward_after',
            style: AppFont.font12W600White.copyWith(
              color: AppColor.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Gap(10),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 6,
              backgroundColor: const Color(0xFF9098B4).withAlpha(77),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColor.primary),
            ),
          ),
        ],
      ),
    );
  }
}
