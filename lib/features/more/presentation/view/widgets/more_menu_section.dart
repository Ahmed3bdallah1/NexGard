import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MoreMenuSection extends StatelessWidget {
  const MoreMenuSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: AppFont.font16W600NearlyWhite.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const Gap(12),
        Container(
          decoration: BoxDecoration(                                                                                                                                                                                    
            gradient: AppColor.primaryGradient,
            color: const Color(0xFF1A2B4A).withAlpha(179),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.white.withAlpha(15),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Column(
              children: children,
            ),
          ),
        ),
      ],
    );
  }
}
