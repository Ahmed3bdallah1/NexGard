import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PetGenderSelector extends StatelessWidget {
  const PetGenderSelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  static const male = 'Male';
  static const female = 'Female';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            'Gender'.tr,
            style: AppFont.font14W500Black.copyWith(
              color: Colors.white.withAlpha(230),
            ),
          ),
        ),
        const Gap(8),
        Row(
          children: [
            Expanded(
              child: _GenderOption(
                label: male.tr,
                value: male,
                isSelected: selected == male,
                onTap: () => onSelected(male),
              ),
            ),
            const Gap(12),
            Expanded(
              child: _GenderOption(
                label: female.tr,
                value: female,
                isSelected: selected == female,
                onTap: () => onSelected(female),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _GenderOption extends StatelessWidget {
  const _GenderOption({
    required this.label,
    required this.value,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        splashFactory: InkRipple.splashFactory,
        splashColor: AppColor.primary.withAlpha(26),
        highlightColor: AppColor.primary.withAlpha(13),
        child: Ink(
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFF162A45),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppColor.primary
                  : const Color(0xFF243B5C),
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: AppFont.font14W500Grey2.copyWith(
                color: isSelected
                    ? AppColor.primary
                    : Colors.white.withAlpha(153),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
