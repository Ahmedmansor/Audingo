import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/bold_text_style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class CustomVerificationCodeInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final StreamController<ErrorAnimationType>? errorController;
  final Function(String) onChanged;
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
  final bool hasEyeICon;
  final bool? isHidden;
  final bool? centeredTitle;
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
    required this.onChanged,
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
    this.hasEyeICon = false,
    this.obscureText = true,
    this.labelText,
  });

  @override
  State<CustomVerificationCodeInput> createState() =>
      _CustomVerificationCodeInputState();
}

class _CustomVerificationCodeInputState
    extends State<CustomVerificationCodeInput> {
  late bool obscureText;

  @override
  void initState() {
    obscureText = widget.obscureText;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CustomVerificationCodeInput oldWidget) {
    obscureText = widget.obscureText;
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return (!widget.hasEyeICon)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.labelText != null)
                Align(
                  alignment: widget.centeredTitle!
                      ? Alignment.center
                      : Alignment.centerLeft,
                  child: Text(
                    widget.labelText!,
                    textAlign: TextAlign.center,
                    style: widget.labelStyle ??
                        Theme.of(context).textTheme.titleSmall!.bold.copyWith(
                              color: AppColors.subhead,
                            ),
                  ),
                ),
              Container(
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: PinCodeTextField(
                  appContext: widget.context,
                  length: widget.numberOfFields,
                  enableActiveFill: true,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(4),
                    fieldHeight: 50,
                    fieldWidth: (MediaQuery.of(context).size.width /
                            widget.numberOfFields) -
                        (widget.numberOfFields == 6 ? 16 : 32),
                    borderWidth: 1.5,
                    activeFillColor: widget.activeFillColor ?? Colors.white,
                    inactiveFillColor:
                        widget.inactiveFillColor ?? Colors.transparent,
                    selectedColor: widget.selectedColor ?? Colors.white,
                    activeColor: widget.activeColor ?? Colors.black12,
                    selectedFillColor: widget.selectedFillColor ??
                        Theme.of(context).primaryColor,
                    inactiveColor: widget.inactiveColor ?? Colors.black12,
                    errorBorderColor: AppColors.errorColorBg,
                  ),
                  inputFormatters: widget.digitsOnly
                      ? [FilteringTextInputFormatter.digitsOnly]
                      : [],
                  keyboardType: TextInputType.number,
                  controller: widget.textEditingController,
                  obscureText: widget.isHidden!,
                  textStyle: TextStyle(
                    color: widget.textColor ?? Colors.black,
                  ),
                  animationType: AnimationType.fade,
                  animationDuration: const Duration(milliseconds: 300),
                  errorAnimationController: widget.errorController,
                  // Pass it here
                  onChanged: (value) {
                    widget.onChanged(value);
                  },
                ),
              ),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text(widget.labelText!),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(0, 16, 16, 0),
                    child: PinCodeTextField(
                      appContext: widget.context,
                      length: widget.numberOfFields,
                      enableActiveFill: true,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(4),
                        fieldHeight: 43,
                        fieldWidth: 55,
                        borderWidth: 1.5,
                        activeFillColor: widget.activeFillColor ?? Colors.white,
                        inactiveFillColor:
                            widget.inactiveFillColor ?? Colors.transparent,
                        selectedColor: widget.selectedColor ?? Colors.white,
                        activeColor: widget.activeColor ??
                            Theme.of(context).primaryColor,
                        selectedFillColor:
                            widget.selectedFillColor ?? Colors.white,
                        inactiveColor: widget.inactiveColor ??
                            Theme.of(context).primaryColor,
                        errorBorderColor: Theme.of(context).primaryColor,
                      ),
                      inputFormatters: widget.digitsOnly
                          ? [FilteringTextInputFormatter.digitsOnly]
                          : [],
                      keyboardType: TextInputType.number,
                      controller: widget.textEditingController,
                      obscureText: obscureText,
                      textStyle: TextStyle(color: widget.textColor),
                      animationType: AnimationType.fade,
                      animationDuration: const Duration(milliseconds: 300),
                      errorAnimationController: widget.errorController,
                      // Pass it here
                      onChanged: (value) {
                        widget.onChanged(value);
                      },
                    ),
                  ),
                ],
              ),
              IconButton(
                  onPressed: () {
                    setState(() => obscureText = !obscureText);
                  },
                  icon: const Icon(Icons.remove_red_eye_outlined)),
            ],
          );
  }
}
