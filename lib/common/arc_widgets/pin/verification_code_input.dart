import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/bold_text_style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class CustomVerificationCodeInput extends StatelessWidget {
  final TextEditingController textEditingController;
  final StreamController<ErrorAnimationType>? errorController;
  final Function(String)? onChanged;
  final BuildContext context;
  final int numberOfFields;
  final String? notValidText;
  final Color? textColor;
  final Color? inactiveFillColor;
  final Color? selectedColor;
  final Color? activeColor;
  final Color? selectedFillColor;
  final Color? inactiveColor;
  final Color? activeFillColor;
  final bool? isHidden;
  final bool centeredTitle;
  final bool digitsOnly;
  final bool obscureText;
  final String? labelText;
  final TextStyle? labelStyle;

  const CustomVerificationCodeInput({
    super.key,
    required this.textEditingController,
    this.errorController,
    this.isHidden = true,
    this.labelStyle,
    this.centeredTitle = false,
    this.onChanged,
    required this.context,
    required this.numberOfFields,
    this.notValidText,
    this.textColor,
    this.inactiveFillColor,
    this.selectedColor,
    this.activeColor,
    this.selectedFillColor,
    this.inactiveColor,
    this.activeFillColor,
    this.digitsOnly = true,
    this.obscureText = true,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (labelText != null)
          Align(
            alignment: centeredTitle ? Alignment.center : Alignment.centerLeft,
            child: Text(
              labelText!,
              textAlign: TextAlign.center,
              style: labelStyle ??
                  Theme.of(context)
                      .textTheme
                      .titleSmall!
                      .bold
                      .copyWith(color: Colors.black87),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: PinCodeTextField(
            appContext: context,
            length: numberOfFields,
            enableActiveFill: true,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(4),
              fieldHeight: 50,
              fieldWidth: (MediaQuery.of(context).size.width / numberOfFields) -
                  (numberOfFields == 6 ? 16 : 32),
              borderWidth: 1.5,
              activeFillColor: activeFillColor ?? Colors.white,
              inactiveFillColor: inactiveFillColor ?? Colors.transparent,
              selectedColor: selectedColor ?? Colors.white,
              activeColor: activeColor ?? Colors.black12,
              selectedFillColor: selectedFillColor ?? AppColors.primary,
              inactiveColor: inactiveColor ?? Colors.black12,
              errorBorderColor: AppColors.errorColorBg,
            ),
            inputFormatters:
                digitsOnly ? [FilteringTextInputFormatter.digitsOnly] : [],
            keyboardType: TextInputType.number,
            controller: textEditingController,
            obscureText: isHidden!,
            textStyle: TextStyle(color: textColor),
            animationType: AnimationType.fade,
            animationDuration: const Duration(milliseconds: 300),
            errorAnimationController: errorController,
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ],
    );
  }
}
