import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../config/app_font.dart';
import '../../helper/responsive.dart';
import 'loading_widget.dart';

class CustomFilledButton extends StatelessWidget {
  const CustomFilledButton({
    super.key,
    this.text,
    this.isLoading = false,
    this.isExpanded = false,
    this.color,
    this.fontColor,
    this.height,
    this.radius,
    this.onPressed,
    this.textSize,
    this.width,
    this.widget,
    this.fontWeight,
    this.ignorePressOnNotValid = false,
    this.isValid = true,
  });

  final bool isLoading;

  final Color? color;
  final Color? fontColor;
  final String? text;
  final Widget? widget;
  final void Function()? onPressed;
  final bool isValid;
  final bool isExpanded;
  final double? height;
  final double? width;
  final FontWeight? fontWeight;
  final double? textSize;
  final double? radius;
  final bool ignorePressOnNotValid;

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    final theme = Theme.of(context);
    final buttonColor = color ?? theme.colorScheme.primary;
    final labelColor = fontColor ?? theme.colorScheme.onPrimary;

    return FilledButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          fixedSize: WidgetStateProperty.all(Size(width ?? context.width, height ?? 48)),
          backgroundColor: WidgetStateProperty.all(buttonColor),
          foregroundColor: WidgetStateProperty.all(labelColor),
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius??8)))),
      onPressed:
          isLoading || (ignorePressOnNotValid && !isValid) ? null : onPressed,
      child: isLoading
          ? LoadingWidget(
              color: AppColor.white,
            )
          : widget != null && text != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget!,
                    isExpanded ? const Spacer() : Gap(12),
                    Text(
                      text!,
                      style: AppFont.font20W600White.copyWith(
                          overflow: TextOverflow.ellipsis,
                          color: labelColor,
                          fontSize: textSize ?? 12,
                          fontWeight: fontWeight??FontWeight.w600),
                    ),
                  ],
                )
              : widget != null
                  ? widget!
                  : Text(
                      text!,
                      style: AppFont.font20W600White.copyWith(
                          overflow: TextOverflow.ellipsis,
                          color: labelColor,
                          fontSize: textSize ?? 12,
                          fontWeight: fontWeight??FontWeight.w600),
                    ),
    );
  }
}
