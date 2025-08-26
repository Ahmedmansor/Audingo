import 'package:flutter/material.dart';
import 'package:audingo/common/widgets/fields/app_input_field.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/image_paths.dart';

class PasswordInput extends StatelessWidget {
  const PasswordInput({
    super.key,
    required this.passwordController,
    required this.obscureText,
    required this.callback,
    this.hintText,
    this.labelText,
    this.focusNode,
    this.keyboardType = TextInputType.text,
    this.helperText,
    this.textInputAction = TextInputAction.next,
    this.validator,
  });

  final TextEditingController passwordController;
  final bool obscureText;
  final VoidCallback callback;
  final String? hintText;
  final String? labelText;
  final FocusNode? focusNode;
  final TextInputType keyboardType;
  final FormFieldValidator<String>? validator;
  final String? helperText;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return AppInputField(
      focusNode: focusNode,
      labelText: labelText,
      controller: passwordController,
      keyboardType: keyboardType,
      hintText: hintText ?? Localization.keys.hintEnterPassword,
      obscureText: obscureText,
      suffixIcon: Padding(
        padding: const EdgeInsets.all(14),
        child: GestureDetector(
          onTap: callback,
          child: SvgAsset(
            !obscureText ? ImagePaths.icInvisible : ImagePaths.icVisible,
          ),
        ),
      ),
      textInputAction: textInputAction,
      validator: validator,
    );
  }
}
