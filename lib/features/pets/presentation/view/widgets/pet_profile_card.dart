import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/ui/shared_widgets/image_or_svg.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PetProfileCard extends StatelessWidget {
  const PetProfileCard({
    super.key,
    required this.name,
    required this.species,
    required this.breed,
    required this.age,
    required this.weight,
    required this.avatarAsset,
    this.onTap,
  });

  final String name;
  final String species;
  final String breed;
  final String age;
  final String weight;
  final String avatarAsset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
                child: ImageOrSvg(
                  avatarAsset,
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
                        Text(
                          name,
                          style: AppFont.font14W500Grey2.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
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
                    ),
                    const Gap(4),
                    Row(
                      children: [
                        Text(
                          breed,
                          style: AppFont.font12w500Grey2.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          ' • ',
                          style: AppFont.font12w500Grey2.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          age,
                          style: AppFont.font12w500Grey2.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Text(
                          ' • ',
                          style: AppFont.font12w500Grey2.copyWith(
                            color: const Color(0xFF9098B4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
