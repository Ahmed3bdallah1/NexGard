import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/points/domain/entities/points_transaction_entity.dart';
import 'package:NexGard/helper/format_date.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PointsTransactionCard extends StatelessWidget {
  const PointsTransactionCard({
    super.key,
    required this.transaction,
  });

  final PointsTransactionEntity transaction;

  @override
  Widget build(BuildContext context) {
    final pointsColor =
        transaction.isPositive ? AppColor.primary : AppColor.danger;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: AppColor.primaryGradient,
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withAlpha(15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: pointsColor.withAlpha(38),
              shape: BoxShape.circle,
            ),
            child: Icon(
              transaction.isPositive
                  ? Icons.add_rounded
                  : Icons.remove_rounded,
              color: pointsColor,
              size: 22,
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.displayDescription,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppFont.font14W500Grey2.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Gap(4),
                Text(
                  transaction.displayTypeLabel.tr,
                  style: AppFont.font12w500Grey2.copyWith(
                    color: const Color(0xFF9098B4),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                if (transaction.createdAt.isNotEmpty) ...[
                  const Gap(2),
                  Text(
                    FormatDate.call(transaction.createdAt, addJm: true),
                    style: AppFont.font12w500Grey2.copyWith(
                      color: const Color(0xFF9098B4),
                      fontWeight: FontWeight.w400,
                    ),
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
            child: Text(
              '${transaction.displayPointsPrefix}${transaction.points.abs()} ${'pts'.tr}',
              style: AppFont.font10w400White.copyWith(
                color: pointsColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
