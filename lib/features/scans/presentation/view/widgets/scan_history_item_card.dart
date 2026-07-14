import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/scans/domain/entities/scan_history_item_entity.dart';
import 'package:NexGard/helper/format_date.dart';
import 'package:NexGard/ui/shared_widgets/localized_number_text.dart';
import 'package:NexGard/ui/shared_widgets/product_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ScanHistoryItemCard extends StatelessWidget {
  const ScanHistoryItemCard({
    super.key,
    required this.item,
  });

  final ScanHistoryItemEntity item;

  @override
  Widget build(BuildContext context) {
    final sourceName = item.displaySourceName;
    final date = item.displayDate;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: AppColor.defaultBorder,
        gradient: AppColor.primaryGradient,
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ProductImage(
            imageUrl: item.product?.displayImageUrl,
            width: 56,
            height: 56,
            borderRadius: BorderRadius.circular(10),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Product Scanned'.tr,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (date != null && date.isNotEmpty) ...[
                  const Gap(4),
                  Text(
                    FormatDate.call(date),
                    style: AppFont.font12w500Grey2.copyWith(
                      color: const Color(0xFF9098B4),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
                if (sourceName != null) ...[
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
                      Flexible(
                        child: Text(
                          sourceName,
                          style: AppFont.font12w500Grey2.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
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
            child: PointsBadgeText(points: item.earnedPoints),
          ),
        ],
      ),
    );
  }
}
