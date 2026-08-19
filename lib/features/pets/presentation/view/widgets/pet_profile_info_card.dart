import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/core/service/localization_service/localization_service.dart';
import 'package:NexGard/features/pets/domain/entities/pet_entity.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetProfileInfoCard extends StatelessWidget {
  const PetProfileInfoCard({
    super.key,
    required this.pet,
  });

  final PetEntity pet;

  @override
  Widget build(BuildContext context) {
    final isArabic = localeService.isArabic;
    final ageLabel = pet.displayAgeLabel(
      yearsLabel: 'years'.tr,
      isArabic: isArabic,
    );
    final weightLabel = pet.displayWeightKgLabel(isArabic: isArabic);
    final rows = <MapEntry<String, String>>[
      if (pet.name.trim().isNotEmpty) MapEntry('Pet Name'.tr, pet.name.trim()),
      if (ageLabel != null) MapEntry('Age'.tr, ageLabel),
      if (pet.displayTypeLabel.isNotEmpty)
        MapEntry('Pet Type'.tr, pet.displayTypeLabel.tr),
      if (pet.displayBreed != null) MapEntry('Breed'.tr, pet.displayBreed!),
      if (weightLabel != null) MapEntry('Weight'.tr, weightLabel),
      if (pet.displayGenderLabel('Male'.tr, 'Female'.tr) != null)
        MapEntry(
          'Gender'.tr,
          pet.displayGenderLabel('Male'.tr, 'Female'.tr)!,
        ),
      if (pet.vetName != null && pet.vetName!.trim().isNotEmpty)
        MapEntry('Vet'.tr, pet.vetName!.trim()),
    ];

    if (rows.isEmpty) return const SizedBox.shrink();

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
            'Pet Info'.tr,
            style: AppFont.font16W600NearlyWhite.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const Gap(16),
          for (var i = 0; i < rows.length; i++) ...[
            _InfoRow(label: rows[i].key, value: rows[i].value),
            if (i < rows.length - 1) const Gap(12),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 4,
          child: Text(
            label,
            style: AppFont.font14W500Grey2.copyWith(
              color: Colors.white.withAlpha(179),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppFont.font14W500Grey2.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
