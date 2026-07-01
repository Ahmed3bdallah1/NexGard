import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RewardDetailInfoCard extends StatelessWidget {
  const RewardDetailInfoCard({
    super.key,
    required this.title,
    required this.body,
    this.bullets = const [],
  });

  final String title;
  final String? body;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    final description = body?.trim();
    final hasBody = description != null && description.isNotEmpty;
    final hasBullets = bullets.isNotEmpty;

    if (!hasBody && !hasBullets) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A2B4A).withAlpha(179),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withAlpha(15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title.tr,
            style: AppFont.font16W600NearlyWhite.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (hasBody) ...[
            const Gap(12),
            Text(
              description,
              style: AppFont.font14W500Grey2.copyWith(
                color: Colors.white.withAlpha(204),
                fontWeight: FontWeight.w400,
                height: 1.45,
              ),
            ),
          ],
          if (hasBullets) ...[
            const Gap(12),
            for (final bullet in bullets) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ',
                    style: AppFont.font14W500Grey2.copyWith(
                      color: Colors.white.withAlpha(179),
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      bullet,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white.withAlpha(179),
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(8),
            ],
          ],
        ],
      ),
    );
  }
}
