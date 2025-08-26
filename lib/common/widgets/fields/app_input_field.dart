import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/app_paddings.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/dimensions.dart';

class AppInputField extends StatelessWidget {
  static const _errorMaxLines = 3;
  static const _maxLines = 1;
  static const _contentPadding = EdgeInsets.symmetric(
    horizontal: Dimensions.dp16,
    vertical: Dimensions.dp10,
  );

  final TextEditingController controller;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final String hintText;
  final TextStyle? hintStyle;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final InputDecoration? disabledDecoration;
  final String? errorMessage;
  final bool autofocus;
  final FocusNode? focusNode;
  final bool enabled;
  final ValueChanged<String>? onFieldSubmitted;
  final String? labelText;
  final int? maxLength;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final bool? disableEditing;
  final BorderRadius borderRadius;
  final TextAlign? textAlign;

  const AppInputField({
    super.key,
    required this.controller,
    required this.keyboardType,
    required this.hintText,
    this.textInputAction = TextInputAction.next,
    this.validator,
    this.onChanged,
    this.autofocus = false,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
    this.hintStyle,
    this.errorMessage,
    this.focusNode,
    this.onFieldSubmitted,
    this.enabled = true,
    this.labelText,
    this.maxLength,
    this.maxLines = _maxLines,
    this.inputFormatters,
    this.disabledDecoration,
    this.disableEditing,
    this.borderRadius = AppRadius.dp30,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (labelText != null)
          Padding(
            padding: AppPadding.allWithoutTop,
            child: Text(
              labelText!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
        TextFormField(
          controller: controller,
          maxLength: maxLength,
          buildCounter: maxLength != null
              ? (context,
                  {required currentLength, required isFocused, maxLength}) {
                  return Text(
                    '$currentLength / $maxLength',
                    style: context.textTheme.bodySmall?.copyWith(
                      color: AppColors.subhead,
                    ),
                  );
                }
              : null,
          textInputAction: textInputAction,
          keyboardType: keyboardType,
          onChanged: onChanged,
          validator: validator,
          obscureText: obscureText,
          autofocus: autofocus,
          onFieldSubmitted: onFieldSubmitted,
          focusNode: focusNode,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          enabled: disableEditing != null ? !disableEditing! : enabled,
          maxLines: maxLines,
          textAlign: textAlign ?? TextAlign.start,
          inputFormatters: inputFormatters,
          style: disableEditing ?? enabled
              ? context.textTheme.bodyMedium?.copyWith(color: AppColors.black)
              : null,
          decoration: disableEditing ?? enabled
              ? InputDecoration(
                  hintText: hintText,
                  counter: null,
                  counterText: null,
                  contentPadding: _contentPadding,
                  hintStyle: hintStyle ??
                      context.textTheme.bodyMedium
                          ?.copyWith(color: AppColors.subhead),
                  border: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: AppColors.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: AppColors.error),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: AppColors.outline),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: AppColors.outline),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(color: Colors.red.shade300),
                  ),
                  errorText: errorMessage,
                  suffixIcon: suffixIcon,
                  prefixIcon: prefixIcon,
                  errorMaxLines: _errorMaxLines,
                )
              : (disabledDecoration ??
                  InputDecoration(
                    hintText: hintText,
                    counter: null,
                    counterText: null,
                    contentPadding: _contentPadding,
                    hintStyle: hintStyle ??
                        context.textTheme.bodyMedium
                            ?.copyWith(color: AppColors.subhead),
                    border: OutlineInputBorder(
                      borderRadius: borderRadius,
                      borderSide: BorderSide(color: AppColors.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: borderRadius,
                      borderSide: BorderSide(color: AppColors.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: borderRadius,
                      borderSide: BorderSide(color: AppColors.outline),
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: borderRadius,
                      borderSide: BorderSide(
                        color: errorMessage != null
                            ? AppColors.error
                            : AppColors.disabledBorder,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: borderRadius,
                      borderSide: BorderSide(color: AppColors.error),
                    ),
                    errorText: errorMessage,
                    suffixIcon: suffixIcon,
                    prefixIcon: prefixIcon,
                    errorMaxLines: _errorMaxLines,
                  )),
        ),
      ],
    );
  }
}
