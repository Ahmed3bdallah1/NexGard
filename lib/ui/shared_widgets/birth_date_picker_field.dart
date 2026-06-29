import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../ui.dart';
import 'custom_text_field.dart';

/// Birth date field that opens a date picker instead of manual text entry.
/// Must be placed under a [ReactiveForm].
class BirthDatePickerField extends StatelessWidget {
  const BirthDatePickerField({
    super.key,
    required this.formControlName,
    this.labelText,
    this.hintText,
    this.radius = 14,
    this.style = 2,
  });

  final String formControlName;
  final String? labelText;
  final String? hintText;
  final double radius;
  final int style;

  @override
  Widget build(BuildContext context) {
    final label = labelText?.tr ?? 'birthday'.tr;
    final hint = hintText?.tr ?? 'birthday'.tr;
    return ReactiveFormConsumer(
      builder: (context, form, _) {
        final control = form.control(formControlName);
        final currentDate = control.value as String?;

        return CustomTextField(
          style: style,
          labelText: label,
          hintText: hint,
          formControlName: formControlName,
          radius: radius,
          ignore: true,
          iconButton: const Icon(Icons.calendar_today_outlined, size: 20),
          onTap: () {
            UIHelper.showDateTimePickerHelper(
              context,
              date: currentDate != null && currentDate.isNotEmpty
                  ? currentDate
                  : null,
              onSelectedDateTime: (val) => control.value = val,
            );
          },
        );
      },
    );
  }
}
