import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audingo/core/extension/bold_text_style.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerificationCodeInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final StreamController<ErrorAnimationType>? errorController;
  final Function(String) onChanged;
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

  const VerificationCodeInput({
    super.key,
    required this.textEditingController,
    this.errorController,
    this.isHidden = true,
    this.labelStyle,
    this.centeredTitle = false,
    required this.onChanged,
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
  State<VerificationCodeInput> createState() =>
      _CustomVerificationCodeInputState();
}

class _CustomVerificationCodeInputState extends State<VerificationCodeInput> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (widget.labelText != null)
          Align(
            alignment:
                widget.centeredTitle ? Alignment.center : Alignment.centerLeft,
            child: Text(
              widget.labelText!,
              textAlign: TextAlign.center,
              style: widget.labelStyle ??
                  Theme.of(context).textTheme.titleSmall!.bold.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: PinCodeTextField(
            appContext: context,
            length: widget.numberOfFields,
            enableActiveFill: true,
            pinTheme: PinTheme(
              shape: PinCodeFieldShape.box,
              borderRadius: BorderRadius.circular(4),
              fieldHeight: 50,
              fieldWidth:
                  (MediaQuery.of(context).size.width / widget.numberOfFields) -
                      (widget.numberOfFields == 6 ? 16 : 32),
              borderWidth: 1.5,
              activeFillColor: widget.activeFillColor ?? Colors.white,
              inactiveFillColor: widget.inactiveFillColor ?? Colors.transparent,
              selectedColor: widget.selectedColor ?? Colors.white,
              activeColor: widget.activeColor ?? Colors.black12,
              selectedFillColor: widget.selectedFillColor ??
                  Theme.of(context)
                      .colorScheme
                      .secondary
                      .withValues(alpha: 0.8),
              inactiveColor: widget.inactiveColor ?? Colors.black12,
              errorBorderColor: Theme.of(context).colorScheme.error,
            ),
            inputFormatters: widget.digitsOnly
                ? [FilteringTextInputFormatter.digitsOnly]
                : [],
            keyboardType: TextInputType.number,
            controller: widget.textEditingController,
            obscureText: widget.isHidden!,
            textStyle: TextStyle(color: widget.textColor ?? Colors.black),
            animationType: AnimationType.fade,
            animationDuration: const Duration(milliseconds: 300),
            errorAnimationController: widget.errorController,
            onChanged: widget.onChanged,
          ),
        ),
      ],
    );
  }
}
