import 'package:NexGard/config/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../config/app_color.dart';
import '../../helper/responsive.dart';

class CustomOTP extends StatelessWidget {
  const CustomOTP({
    super.key,
    this.onCompleted,
    this.onChanged,
    this.controller,
    this.length = 5,
    this.lightSurface = false,
  });

  final ValueChanged<String>? onCompleted;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final int length;
  final bool lightSurface;

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    const lightActive = Color(0xFF43936C);
    const lightInactive = Color(0xFFE2E8F0);
    final textStyle = lightSurface
        ? AppFont.font18W700Black
        : AppFont.font18W700NearlyWhite;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: PinCodeTextField(
        controller: controller,
        length: length,
        obscureText: false,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        keyboardType: TextInputType.number,
        animationType: AnimationType.fade,
        backgroundColor: Colors.transparent,
        textStyle: textStyle,
        pastedTextStyle: textStyle,
        enableActiveFill: true,
        pinTheme: PinTheme(
          borderRadius: BorderRadius.circular(lightSurface ? 12 : 20),
          shape: lightSurface ? PinCodeFieldShape.box : PinCodeFieldShape.underline,
          selectedFillColor: lightSurface ? Colors.white : Colors.transparent,
          inactiveFillColor: lightSurface ? Colors.white : Colors.transparent,
          activeFillColor: lightSurface ? Colors.white : AppColor.cardColor,
          activeColor: lightSurface ? lightActive : AppColor.primary,
          inactiveColor: lightSurface ? lightInactive : AppColor.grey2,
          selectedColor: lightSurface ? lightActive : AppColor.primary,
          fieldWidth: lightSurface ? 52 : 50,
          fieldHeight: lightSurface ? 56 : 60,
          borderWidth: lightSurface ? 1.5 : 0,
        ),
        onCompleted: onCompleted,
        onChanged: onChanged,
        appContext: context,
      ),
    );
  }
}
