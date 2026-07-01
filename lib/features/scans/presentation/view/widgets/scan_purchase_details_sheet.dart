import 'package:NexGard/config/app_font.dart';
import 'package:NexGard/features/clinics/presentation/managers/clinics_provider.dart';
import 'package:NexGard/features/pets/presentation/managers/pets_provider.dart';
import 'package:NexGard/features/scans/domain/entities/complete_scan_input.dart';
import 'package:NexGard/features/scans/domain/entities/purchase_source_type.dart';
import 'package:NexGard/features/scans/domain/entities/scan_validate_entity.dart';
import 'package:NexGard/features/scans/presentation/view/widgets/scan_sheet_container.dart';
import 'package:NexGard/features/stores/presentation/managers/stores_provider.dart';
import 'package:NexGard/helper/riverpod.dart';
import 'package:NexGard/ui/shared_widgets/custom_filled_button.dart';
import 'package:NexGard/ui/shared_widgets/custom_text_field.dart';
import 'package:NexGard/ui/shared_widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ScanPurchaseDetailsSheet extends ConsumerStatefulWidget {
  const ScanPurchaseDetailsSheet({
    super.key,
    required this.scanCode,
    required this.validation,
    required this.onContinue,
    this.isSubmitting = false,
  });

  final String scanCode;
  final ScanValidateEntity validation;
  final Future<void> Function(CompleteScanInput input) onContinue;
  final bool isSubmitting;

  @override
  ConsumerState<ScanPurchaseDetailsSheet> createState() =>
      _ScanPurchaseDetailsSheetState();
}

class _ScanPurchaseDetailsSheetState
    extends ConsumerState<ScanPurchaseDetailsSheet> {
  late final FormGroup formGroup;

  @override
  void initState() {
    super.initState();
    formGroup = FormGroup({
      'purchaseSourceType': FormControl<String>(
        validators: [Validators.required],
      ),
      'clinicId': FormControl<String>(),
      'doctorId': FormControl<String>(),
      'petId': FormControl<String>(),
      'storeId': FormControl<String>(),
      'purchaseDate': FormControl<DateTime>(),
      'invoiceNumber': FormControl<String>(),
      'notes': FormControl<String>(),
    });
    formGroup.control('purchaseSourceType').valueChanges.listen((_) {
      _resetDependentFields();
      setState(() {});
    });
  }

  @override
  void dispose() {
    formGroup.dispose();
    super.dispose();
  }

  void _resetDependentFields() {
    formGroup.control('clinicId').reset();
    formGroup.control('doctorId').reset();
    formGroup.control('petId').reset();
    formGroup.control('storeId').reset();
    formGroup.control('purchaseDate').reset();
    formGroup.control('invoiceNumber').reset();
    formGroup.control('notes').reset();
  }

  String? get _sourceType =>
      formGroup.control('purchaseSourceType').value as String?;

  Future<void> _pickPurchaseDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColor.primary,
              surface: Color(0xFF1A2B4A),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      formGroup.control('purchaseDate').value = picked;
    }
  }

  Future<void> _submit() {
    final source = _sourceType;
    if (source == null || source.isEmpty) {
      formGroup.markAllAsTouched();
      return Future.value();
    }

    if (!_validateForSource(source)) {
      formGroup.markAllAsTouched();
      return Future.value();
    }

    final purchaseDate = formGroup.control('purchaseDate').value as DateTime?;
    final input = CompleteScanInput(
      code: widget.scanCode,
      purchaseSourceType: source,
      clinicId: formGroup.control('clinicId').value as String?,
      doctorId: formGroup.control('doctorId').value as String?,
      petId: formGroup.control('petId').value as String?,
      storeId: formGroup.control('storeId').value as String?,
      purchaseDate: purchaseDate?.toUtc().toIso8601String(),
      invoiceNumber:
          (formGroup.control('invoiceNumber').value as String?)?.trim(),
      notes: (formGroup.control('notes').value as String?)?.trim(),
    );

    return widget.onContinue(input);
  }

  bool _validateForSource(String source) {
    switch (source) {
      case PurchaseSourceType.clinic:
        return _hasValue('clinicId') &&
            _hasValue('doctorId') &&
            _hasValue('petId') &&
            formGroup.control('purchaseDate').value != null;
      case PurchaseSourceType.store:
        return _hasValue('storeId') &&
            formGroup.control('purchaseDate').value != null;
      case PurchaseSourceType.online:
        return _hasValue('invoiceNumber');
      default:
        return false;
    }
  }

  bool _hasValue(String controlName) {
    final value = formGroup.control(controlName).value as String?;
    return value != null && value.trim().isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    return ScanSheetContainer(
      title: 'Purchase Details',
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight - 80),
        child: ReactiveForm(
          formGroup: formGroup,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField<String>(
                  style: 3,
                  labelText: 'Where did you buy this pack?'.tr,
                  hintText: 'Choose purchase source'.tr,
                  formControlName: 'purchaseSourceType',
                  type: TextFieldType.selectable,
                  radius: 12,
                  items: [
                    DropdownMenuItem(
                      value: PurchaseSourceType.clinic,
                      child: Text('Clinic'.tr),
                    ),
                    DropdownMenuItem(
                      value: PurchaseSourceType.store,
                      child: Text('Store'.tr),
                    ),
                    DropdownMenuItem(
                      value: PurchaseSourceType.online,
                      child: Text('Online'.tr),
                    ),
                  ],
                ),
                const Gap(18),
                if (_sourceType == PurchaseSourceType.clinic)
                  _ClinicFields(formGroup: formGroup)
                else if (_sourceType == PurchaseSourceType.store)
                  _StoreFields(formGroup: formGroup)
                else if (_sourceType == PurchaseSourceType.online)
                  CustomTextField(
                    style: 3,
                    labelText: 'Invoice Number'.tr,
                    hintText: 'Enter invoice number'.tr,
                    formControlName: 'invoiceNumber',
                    radius: 12,
                  ),
                if (_sourceType == PurchaseSourceType.clinic ||
                    _sourceType == PurchaseSourceType.store) ...[
                  const Gap(18),
                  ReactiveFormConsumer(
                    builder: (context, form, _) {
                      final date =
                          form.control('purchaseDate').value as DateTime?;
                      final label = date != null
                          ? DateFormat.yMMMd().format(date)
                          : 'Select purchase date'.tr;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              'Purchase Date'.tr,
                              style: AppFont.font14W500Black.copyWith(
                                color: Colors.white.withAlpha(230),
                              ),
                            ),
                          ),
                          const Gap(8),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: widget.isSubmitting
                                  ? null
                                  : _pickPurchaseDate,
                              borderRadius: BorderRadius.circular(12),
                              child: Ink(
                                height: 58,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 14),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF162A45),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFF243B5C),
                                  ),
                                ),
                                child: Align(
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(
                                    label,
                                    style: AppFont.font16W400Black.copyWith(
                                      color: date != null
                                          ? Colors.white
                                          : Colors.white.withAlpha(102),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
                if (_sourceType == PurchaseSourceType.clinic) ...[
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Invoice Number (Optional)'.tr,
                    hintText: 'Enter invoice number'.tr,
                    formControlName: 'invoiceNumber',
                    radius: 12,
                  ),
                  const Gap(18),
                  CustomTextField(
                    style: 3,
                    labelText: 'Notes (Optional)'.tr,
                    hintText: 'Enter notes'.tr,
                    formControlName: 'notes',
                    radius: 12,
                    maxLines: 3,
                    inputType: TextInputType.multiline,
                  ),
                ],
                const Gap(24),
                CustomFilledButton(
                  text: 'Continue'.tr,
                  height: 54,
                  radius: 12,
                  isLoading: widget.isSubmitting,
                  isValid: !widget.isSubmitting,
                  onPressed: widget.isSubmitting ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ClinicFields extends ConsumerWidget {
  const _ClinicFields({required this.formGroup});

  final FormGroup formGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clinicsAsync = ref.watch(clinicsProvider);

    return clinicsAsync.customWhen(
      ref: ref,
      refreshable: clinicsProvider.future,
      loading: () => const Center(child: LoadingWidget()),
      data: (page) => ReactiveFormConsumer(
        builder: (context, form, _) {
          final clinicId =
              form.control('clinicId').value as String? ?? '';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField<String>(
                style: 3,
                labelText: 'Clinic'.tr,
                hintText: 'Choose clinic'.tr,
                formControlName: 'clinicId',
                type: TextFieldType.selectable,
                radius: 12,
                items: page.clinics
                    .map(
                      (clinic) => DropdownMenuItem<String>(
                        value: clinic.id,
                        child: Text(clinic.displayLabel),
                      ),
                    )
                    .toList(),
                onChanged: (_) {
                  form.control('doctorId').reset();
                },
              ),
              const Gap(18),
              if (clinicId.isEmpty)
                _PlaceholderField(
                  label: 'Doctor'.tr,
                  hint: 'Select clinic first'.tr,
                )
              else
                _DoctorField(clinicId: clinicId, formGroup: formGroup),
              const Gap(18),
              _PetField(formGroup: formGroup),
            ],
          );
        },
      ),
    );
  }
}

class _DoctorField extends ConsumerWidget {
  const _DoctorField({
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
      loading: () => const Center(child: LoadingWidget()),
      data: (page) {
        if (page.doctors.isEmpty) {
          return _PlaceholderField(
            label: 'Doctor'.tr,
            hint: 'No doctors found'.tr,
          );
        }
        return CustomTextField<String>(
          style: 3,
          labelText: 'Doctor'.tr,
          hintText: 'Choose doctor'.tr,
          formControlName: 'doctorId',
          type: TextFieldType.selectable,
          radius: 12,
          items: page.doctors
              .map(
                (doctor) => DropdownMenuItem<String>(
                  value: doctor.id,
                  child: Text(doctor.displayLabel),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _PetField extends ConsumerWidget {
  const _PetField({required this.formGroup});

  final FormGroup formGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsListProvider);

    return petsAsync.customWhen(
      ref: ref,
      refreshable: petsListProvider.future,
      loading: () => const Center(child: LoadingWidget()),
      data: (page) {
        if (page.pets.isEmpty) {
          return _PlaceholderField(
            label: 'Pet'.tr,
            hint: 'No pets found'.tr,
          );
        }
        return CustomTextField<String>(
          style: 3,
          labelText: 'Pet'.tr,
          hintText: 'Choose pet'.tr,
          formControlName: 'petId',
          type: TextFieldType.selectable,
          radius: 12,
          items: page.pets
              .map(
                (pet) => DropdownMenuItem<String>(
                  value: pet.id,
                  child: Text(pet.name),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _StoreFields extends ConsumerWidget {
  const _StoreFields({required this.formGroup});

  final FormGroup formGroup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storesAsync = ref.watch(storesProvider);

    return storesAsync.customWhen(
      ref: ref,
      refreshable: storesProvider.future,
      loading: () => const Center(child: LoadingWidget()),
      data: (page) {
        if (page.stores.isEmpty) {
          return _PlaceholderField(
            label: 'Store'.tr,
            hint: 'No stores found'.tr,
          );
        }
        return CustomTextField<String>(
          style: 3,
          labelText: 'Store or Clinic Name'.tr,
          hintText: 'Choose store'.tr,
          formControlName: 'storeId',
          type: TextFieldType.selectable,
          radius: 12,
          items: page.stores
              .map(
                (store) => DropdownMenuItem<String>(
                  value: store.id,
                  child: Text(store.displayLabel),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _PlaceholderField extends StatelessWidget {
  const _PlaceholderField({
    required this.label,
    required this.hint,
  });

  final String label;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            label,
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
            hint,
            style: AppFont.font16W400Black.copyWith(
              color: Colors.white.withAlpha(102),
            ),
          ),
        ),
      ],
    );
  }
}
