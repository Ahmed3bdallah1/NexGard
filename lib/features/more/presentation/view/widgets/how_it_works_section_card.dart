import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/more/domain/entities/how_it_works_section_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HowItWorksSectionCard extends StatelessWidget {
  const HowItWorksSectionCard({
    super.key,
    required this.step,
    required this.section,
    required this.icon,
  });

  final int step;
  final HowItWorksSectionEntity section;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$step',
                  style: AppFont.font14W600White.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          icon,
                          color: AppColor.primary,
                          size: 20,
                        ),
                        const Gap(8),
                        Expanded(
                          child: Text(
                            section.titleKey.tr,
                            style: AppFont.font16W600NearlyWhite.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(10),
                    Text(
                      section.bodyKey.tr,
                      style: AppFont.font14W500Grey2.copyWith(
                        color: Colors.white.withAlpha(204),
                        fontWeight: FontWeight.w400,
                        height: 1.55,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
