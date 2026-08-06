import 'package:NexGard/config/app_assets.dart';
import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/service/localization_service/localization_service.dart';
import 'package:NexGard/features/pets/domain/entities/pet_entity.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetProfileCard extends StatelessWidget {
  const PetProfileCard({
    super.key,
    required this.pet,
    this.onTap,
  });

  final PetEntity pet;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final species = pet.displayTypeLabel.tr;
    final breed = pet.displayBreed;
    final isArabic = localeService.isArabic;
    final age = pet.displayAgeLabel(
      yearsLabel: 'years'.tr,
      isArabic: isArabic,
    );
    final weight = pet.displayWeightLabel(isArabic: isArabic);
    final imageUrl = pet.displayImageUrl;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        splashFactory: InkRipple.splashFactory,
        splashColor: Colors.white.withAlpha(20),
        highlightColor: Colors.white.withAlpha(13),
        child: Ink(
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
              ClipOval(
                child: imageUrl != null
                    ? ImageOrSvg(
                        imageUrl,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                      )
                    : ImageOrSvg(
                        AppAssets.profile,
                        width: 52,
                        height: 52,
                        fit: BoxFit.cover,
                        isLocal: true,
                      ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            pet.name,
                            style: AppFont.font14W500Grey2.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (species.isNotEmpty) ...[
                          Text(
                            ' (',
                            style: AppFont.font14W500Grey2.copyWith(
                              color: const Color(0xFF9098B4),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            species,
                            style: AppFont.font14W500Grey2.copyWith(
                              color: const Color(0xFF9098B4),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            ')',
                            style: AppFont.font14W500Grey2.copyWith(
                              color: const Color(0xFF9098B4),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (breed != null || age != null || weight != null) ...[
                      const Gap(4),
                      Row(
                        children: [
                          if (breed != null) ...[
                            Flexible(
                              child: Text(
                                breed,
                                style: AppFont.font12w500Grey2.copyWith(
                                  color: const Color(0xFF9098B4),
                                  fontWeight: FontWeight.w400,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                          if (breed != null && (age != null || weight != null))
                            Text(
                              ' • ',
                              style: AppFont.font12w500Grey2.copyWith(
                                color: const Color(0xFF9098B4),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          if (age != null) ...[
                            Text(
                              age,
                              style: AppFont.font12w500Grey2.copyWith(
                                color: const Color(0xFF9098B4),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                          if (age != null && weight != null)
                            Text(
                              ' • ',
                              style: AppFont.font12w500Grey2.copyWith(
                                color: const Color(0xFF9098B4),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          if (weight != null)
                            Flexible(
                              child: Text(
                                weight,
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
            ],
          ),
        ),
      ),
    );
  }
}
