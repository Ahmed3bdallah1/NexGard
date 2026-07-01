import 'package:NexGard/features/rewards/domain/entities/reward_clinic_entity.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RewardDetailClinicField extends StatelessWidget {
  const RewardDetailClinicField({
    super.key,
    required this.clinics,
  });

  final List<RewardClinicLinkEntity> clinics;

  @override
  Widget build(BuildContext context) {
    if (clinics.isEmpty) return const SizedBox.shrink();

    return CustomTextField<String>(
        style: 3,
        labelText: 'Clinic'.tr,
        hintText: 'Choose clinic'.tr,
        formControlName: 'clinicId',
        type: TextFieldType.selectable,
        radius: 12,
        items: clinics
            .map(
              (link) => DropdownMenuItem<String>(
                value: link.clinicId,
                child: Text(link.clinic?.name ?? link.clinicId),
              ),
            )
            .toList(),
    );
  }
}
