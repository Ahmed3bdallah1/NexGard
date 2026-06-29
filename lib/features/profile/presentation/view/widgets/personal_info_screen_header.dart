import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PersonalInfoScreenHeader extends StatelessWidget {
  const PersonalInfoScreenHeader({
    super.key,
    required this.onBack,
    this.backgroundColor = const Color(0xFFD0ECE3),
  });

  final VoidCallback onBack;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(8, topPad + 8, 16, 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            color: const Color(0xFF212121),
          ),
          Expanded(
            child: Text(
              'Personal info'.tr,
              textAlign: TextAlign.center,
              style: AppFont.font18W700Black,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}
