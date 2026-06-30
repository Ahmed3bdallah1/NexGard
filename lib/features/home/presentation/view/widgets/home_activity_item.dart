import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HomeActivityItem extends StatelessWidget {
  const HomeActivityItem({
    super.key,
    required this.title,
    required this.date,
    required this.doctorName,
    required this.points,
    required this.imageAsset,
  });

  final String title;
  final String date;
  final String doctorName;
  final int points;
  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withAlpha(15),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: ImageOrSvg(
              imageAsset,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              isLocal: true,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Gap(4),
                Text(
                  date,
                  style: AppFont.font12w500Grey2.copyWith(
                    color: const Color(0xFF9098B4),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const Gap(2),
                Row(
                  children: [
                    Text(
                      'Dr: '.tr,
                      style: AppFont.font12w500Grey2.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      doctorName,
                      style: AppFont.font12w500Grey2.copyWith(
                        color: const Color(0xFF9098B4),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Gap(8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF0B1528),
              borderRadius: BorderRadius.circular(20),
            ),
            child: PointsBadgeText(points: points),
          ),
        ],
      ),
    );
  }
}
