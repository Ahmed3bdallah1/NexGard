import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Localized label around a numeric value using a [Row] (RTL-safe).
class LocalizedNumberText extends StatelessWidget {
  const LocalizedNumberText({
    super.key,
    required this.value,
    required this.beforeKey,
    required this.afterKey,
    this.style,
    this.mainAxisAlignment = MainAxisAlignment.start,
  });

  final String value;
  final String beforeKey;
  final String afterKey;
  final TextStyle? style;
  final MainAxisAlignment mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? AppFont.font12W600White;

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Text(beforeKey.tr, style: textStyle),
        Text(value, style: textStyle),
        Text(afterKey.tr, style: textStyle),
      ],
    );
  }
}

/// `+{points} Points` built as a [Row] (RTL-safe).
class PointsBadgeText extends StatelessWidget {
  const PointsBadgeText({
    super.key,
    required this.points,
    this.showPlus = true,
    this.style,
  });

  final int points;
  final bool showPlus;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ??
        AppFont.font10w400White.copyWith(
          color: AppColor.primary,
          fontWeight: FontWeight.w600,
        );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showPlus) Text('+', style: textStyle),
        Text('$points', style: textStyle),
        Text(' Points'.tr, style: textStyle),
      ],
    );
  }
}
