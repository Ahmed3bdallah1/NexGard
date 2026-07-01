import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/clinics/presentation/managers/clinics_provider.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AddPetClinicDoctorFields extends ConsumerWidget {
  const AddPetClinicDoctorFields({
    super.key,
    required this.formGroup,
    required this.onClinicChanged,
  });

  final FormGroup formGroup;
  final VoidCallback onClinicChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clinicsAsync = ref.watch(clinicsProvider);

    return clinicsAsync.customWhen(
      ref: ref,
      refreshable: clinicsProvider.future,
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: LoadingWidget()),
      ),
      data: (clinicsPage) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ReactiveFormConsumer(
              builder: (context, form, child) {
                return CustomTextField<String>(
                  style: 3,
                  labelText: 'Clinic (Optional)'.tr,
                  hintText: 'Choose clinic'.tr,
                  formControlName: 'clinicId',
                  type: TextFieldType.selectable,
                  radius: 12,
                  items: clinicsPage.clinics
                      .map(
                        (clinic) => DropdownMenuItem<String>(
                          value: clinic.id,
                          child: Text(clinic.displayLabel),
                        ),
                      )
                      .toList(),
                  onChanged: (_) => onClinicChanged(),
                );
              },
            ),
            const Gap(18),
            ReactiveFormConsumer(
              builder: (context, form, child) {
                final selectedClinicId =
                    form.control('clinicId').value as String? ?? '';

                if (selectedClinicId.isEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          'Doctor (Optional)'.tr,
                          style: AppFont.font14W500Black.copyWith(
                            color: Colors.white.withAlpha(230),
                          ),
                        ),
                      ),
                      const Gap(8),
                      Container(
                        height: 58,
                        alignment: AlignmentDirectional.centerStart,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF162A45),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF243B5C)),
                        ),
                        child: Text(
                          'Select clinic first'.tr,
                          style: AppFont.font16W400Black.copyWith(
                            color: Colors.white.withAlpha(102),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                return _DoctorDropdown(
                  clinicId: selectedClinicId,
                  formGroup: formGroup,
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _DoctorDropdown extends ConsumerWidget {
  const _DoctorDropdown({
    required this.clinicId,
    required this.formGroup,
  });

  final String clinicId;
  final FormGroup formGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final doctorsAsync = ref.watch(doctorsProvider(clinicId));

    return doctorsAsync.customWhen(
      ref: ref,
      refreshable: doctorsProvider(clinicId).future,
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Center(child: LoadingWidget()),
      ),
      data: (doctorsPage) {
        if (doctorsPage.doctors.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'Doctor (Optional)'.tr,
                  style: AppFont.font14W500Black.copyWith(
                    color: Colors.white.withAlpha(230),
                  ),
                ),
              ),
              const Gap(8),
              Text(
                'No doctors found'.tr,
                style: AppFont.font14W500Grey2.copyWith(
                  color: Colors.white.withAlpha(153),
                ),
              ),
            ],
          );
        }

        return ReactiveFormConsumer(
          builder: (context, form, child) {
            return CustomTextField<String>(
              style: 3,
              labelText: 'Doctor (Optional)'.tr,
              hintText: 'Choose doctor'.tr,
              formControlName: 'doctorId',
              type: TextFieldType.selectable,
              radius: 12,
              items: doctorsPage.doctors
                  .map(
                    (doctor) => DropdownMenuItem<String>(
                      value: doctor.id,
                      child: Text(doctor.displayLabel),
                    ),
                  )
                  .toList(),
              onChanged: (control) {
                final doctorId = control.value;
                final doctor = doctorsPage.doctors
                    .where((d) => d.id == doctorId)
                    .firstOrNull;
                form.control('vetName').value = doctor?.name;
              },
            );
          },
        );
      },
    );
  }
}
