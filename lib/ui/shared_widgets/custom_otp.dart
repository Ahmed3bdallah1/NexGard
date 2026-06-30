import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

enum OtpFieldStyle { light, dark }

class CustomOTP extends StatelessWidget {
  const CustomOTP({
    super.key,
    this.onCompleted,
    this.onChanged,
    this.controller,
    this.length = 5,
    this.lightSurface = false,
    this.fieldStyle = OtpFieldStyle.light,
    this.fieldWidth,
    this.fieldGap = 8,
  });

  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final int length;
  final bool lightSurface;
  final OtpFieldStyle fieldStyle;
  final double? fieldWidth;
  final double fieldGap;

  @override
  Widget build(BuildContext context) {
    final isDark = fieldStyle == OtpFieldStyle.dark;
    const darkFill = Color(0xFF1A2B4A);
    final boxWidth = fieldWidth ?? (isDark ? 54.0 : 52.0);
    final boxHeight = isDark ? 54.0 : 56.0;

    final textStyle = isDark
        ? AppFont.font18W700NearlyWhite.copyWith(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          )
        : lightSurface
            ? AppFont.font18W700Black
            : AppFont.font18W700NearlyWhite;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: PinCodeTextField(
        controller: controller,
        length: length,
        obscureText: false,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        keyboardType: TextInputType.number,
        animationType: AnimationType.fade,
        animationDuration: const Duration(milliseconds: 150),
        backgroundColor: Colors.transparent,
        textStyle: textStyle,
        pastedTextStyle: textStyle,
        enableActiveFill: true,
        mainAxisAlignment: MainAxisAlignment.center,
        pinTheme: PinTheme(
          borderRadius: BorderRadius.circular(12),
          shape: PinCodeFieldShape.box,
          fieldOuterPadding: EdgeInsets.symmetric(horizontal: fieldGap / 2),
          selectedFillColor:
              isDark ? darkFill.withAlpha(204) : Colors.white,
          inactiveFillColor:
              isDark ? darkFill.withAlpha(179) : Colors.white,
          activeFillColor: isDark ? darkFill.withAlpha(204) : AppColor.cardColor,
          activeColor: AppColor.primary,
          inactiveColor: Colors.transparent,
          selectedColor: AppColor.primary,
          fieldWidth: boxWidth,
          fieldHeight: boxHeight,
          borderWidth: 1.5,
        ),
        onCompleted: onCompleted,
        onChanged: onChanged,
        appContext: context,
      ),
    );
  }
}
