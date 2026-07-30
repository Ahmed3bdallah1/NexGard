import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';

import '../../config/app_font.dart';
import '../../helper/responsive.dart';

enum TextFieldType { text, selectable }

class CustomTextField<T> extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    this.formControlName,
    this.autofillHints,
    this.radius = 12,
    this.inputType = TextInputType.text,
    this.style = 1,
    this.inputFormatter,
    this.paddingFromTop = false,
    this.onEditDone,
    this.onTap,
    this.obscure = false,
    this.maxLines = 1,
    this.control,
    this.iconDataPrefix,
    this.iconColor = Colors.grey,
    this.iconButton,
    this.type = TextFieldType.text,
    this.items,
    this.onChanged,
    this.borderRadius,
    this.hideSelectableIconIfIgnore = true,
    this.ignore = false,
    this.labelText,
    this.prefixText,
    this.suffixText,
    this.focusNode,
  });

  final Iterable<String>? autofillHints;
  final String? formControlName;
  final FormControl<T>? control;
  final String? hintText;
  final String? labelText;
  final FocusNode? focusNode;
  final int style;
  final Widget? iconButton;
  final bool obscure;
  final bool ignore;
  final double radius;
  final int maxLines;
  final VoidCallback? onEditDone;
  final bool paddingFromTop;
  final List<TextInputFormatter>? inputFormatter;
  final TextInputType inputType;
  final void Function()? onTap;
  final TextFieldType type;
  final List<DropdownMenuItem<T>>? items;
  final String? prefixText;
  final String? suffixText;
  final Widget? iconDataPrefix;
  final Color iconColor;
  final ReactiveFormFieldCallback<T>? onChanged;
  final BorderRadius? borderRadius;
  final bool hideSelectableIconIfIgnore;

  @override
  Widget build(BuildContext context) {
    responsiveInit(context);
    final validation = {
      ValidationMessage.email: (controller) => ValidationMessage.email.tr,
      ValidationMessage.required: (controller) => ValidationMessage.required.tr,
      ValidationMessage.number: (controller) => ValidationMessage.number.tr,
      ValidationMessage.minLength: (controller) =>
          ValidationMessage.minLength.tr,
      ValidationMessage.maxLength: (controller) =>
          ValidationMessage.maxLength.tr,
      ValidationMessage.mustMatch: (controller) =>
          ValidationMessage.mustMatch.tr,
      ValidationMessage.max: (_) => 'Age must be less than 20'.tr,
    };
    final bool lightSurface = style == 2;
    final bool darkSurface = style == 3;
    const Color lightBorder = Color(0xFFE2E8F0);
    const Color darkFill = Color(0xFF162A45);
    const Color darkBorder = Color(0xFF243B5C);
    final lightFocus = AppColor.primary;
    final TextStyle inputTextStyle = darkSurface
        ? AppFont.font16W400Black.copyWith(color: Colors.white)
        : lightSurface
            ? AppFont.font16W400Black
            : AppFont.textFiled.copyWith(color: AppColor.white);
    final TextStyle hintTextStyle = darkSurface
        ? AppFont.font16W400Black.copyWith(color: AppColor.disabled)
        : AppFont.hintTextField.copyWith(color: AppColor.disabled);
    final InputDecoration decoration = InputDecoration(
      fillColor: AppColor.cardColor,
      labelStyle: AppFont.labelTextField,
      filled: true,
      suffixIcon: iconButton,
      prefixIcon: iconDataPrefix,
      hintText: hintText,
      prefixText: prefixText,
      suffixText: suffixText,
      prefixStyle: inputTextStyle,
      suffixStyle: inputTextStyle,
      hintStyle: hintTextStyle,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        borderSide: BorderSide(
          color: darkSurface
              ? darkBorder
              : lightSurface
                  ? lightBorder
                  : AppColor.primary,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        borderSide: BorderSide(
          color: darkSurface
              ? darkBorder
              : lightSurface
                  ? lightBorder
                  : AppColor.cardColor,
          width: darkSurface || lightSurface ? 1 : 2,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        borderSide: BorderSide(
          color: darkSurface
              ? darkBorder
              : lightSurface
                  ? lightBorder
                  : AppColor.cardColor,
          width: darkSurface || lightSurface ? 1 : 0,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        borderSide: BorderSide(
          color: darkSurface || lightSurface ? lightFocus : AppColor.primary,
          width: darkSurface || lightSurface ? 1.5 : 2,
        ),
      ),
      isDense: darkSurface || lightSurface,
      contentPadding: darkSurface || lightSurface
          ? const EdgeInsets.symmetric(horizontal: 14, vertical: 14)
          : null,
      constraints: (darkSurface || lightSurface) && maxLines == 1
          ? const BoxConstraints(minHeight: 58, maxHeight: 58)
          : const BoxConstraints(minHeight: 58),
    );
    final wid = type == TextFieldType.text
        ? ReactiveTextField<T>(
            autofillHints: autofillHints,
            contextMenuBuilder: (context, editableTextState) {
              final items = editableTextState.contextMenuButtonItems;
              return AdaptiveTextSelectionToolbar.buttonItems(
                anchors: editableTextState.contextMenuAnchors,
                buttonItems: items,
              );
            },
            // onTapOutside: (controller) {
            //   FocusManager.instance.primaryFocus?.unfocus();
            // },
            textInputAction: inputType == TextInputType.multiline
                ? TextInputAction.newline
                : null,
            formControl: control,
            onSubmitted: (controller) {
              focusNode?.nextFocus();
            },
            onEditingComplete: onEditDone == null
                ? null
                : (controller) {
                    focusNode?.nextFocus();
                    onEditDone?.call();
                  },
            onTap: onTap == null
                ? null
                : (controller) {
                    onTap!.call();
                  },
            keyboardType: inputType,
            maxLines: maxLines,
            inputFormatters: [
              ...?inputFormatter,
              if (inputType == TextInputType.phone)
                FilteringTextInputFormatter.digitsOnly
            ],
            obscureText: obscure,
            style: inputTextStyle,
            textAlignVertical: lightSurface
                ? TextAlignVertical.center
                : (iconButton != null
                    ? TextAlignVertical.center
                    : TextAlignVertical.top),
            formControlName: formControlName,
            decoration: decoration,
            validationMessages: validation,
            onChanged: onChanged,
          )
        : Theme(
            data: Theme.of(context).copyWith(
              canvasColor: darkFill,
              textTheme: Theme.of(context).textTheme.apply(
                    bodyColor: Colors.white,
                    displayColor: Colors.white,
                  ),
            ),
            child: ReactiveDropdownField<T>(
              dropdownColor: darkFill,
              focusColor: Colors.white.withAlpha(26),
              borderRadius: BorderRadius.circular(radius),
              hint: hintText != null
                  ? Text(hintText!, style: hintTextStyle)
                  : null,
              iconEnabledColor:
                  darkSurface ? Colors.white : AppColor.primary,
              iconDisabledColor: AppColor.disabled,
              itemHeight: kMinInteractiveDimension,
              isDense: lightSurface,
              icon: ignore && hideSelectableIconIfIgnore
                  ? const SizedBox.shrink()
                  : null,
              formControl: formControlName != null ? null : control,
              onTap: onTap == null
                  ? null
                  : (controller) {
                      onTap!.call();
                    },
              onChanged: onChanged,
              style: inputTextStyle,
              formControlName: formControlName,
              decoration: decoration,
              items: items!,
              validationMessages: validation,
            ),
          );
    return Column(
      children: [
        if (labelText != null)
          Column(
            children: [
              Align(
                alignment: const AlignmentDirectional(-1, 0),
                child: Text(
                  labelText!,
                  style: darkSurface
                      ? AppFont.font14W500Black.copyWith(
                          color: Colors.white.withAlpha(230),
                        )
                      : AppFont.font14W500Black,
                  textAlign: TextAlign.start,
                ),
              ),
              Gap(darkSurface ? 8 : 10.h),
            ],
          ),
        InkWell(
          onTap: ignore ? onTap : null,
          child: IgnorePointer(
            ignoring: ignore,
            child: wid,
          ),
        ),
      ],
    );
  }
}
