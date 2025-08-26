import 'package:flutter/material.dart';

class AppTextButton extends StatelessWidget {
  final String? text;
  final Function()? onPressed;
  final Color? color;
  final Key? basicInputKey;
  final double? height;

  const AppTextButton({
    super.key = const Key('basic_btn'),
    this.color,
    this.onPressed,
    this.basicInputKey,
    this.height = 40,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      key: key,
      onPressed: onPressed,
      style: FilledButton.styleFrom(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8))),
          side: BorderSide(color: Colors.grey.shade600)),
      child: SizedBox(
        height: height,
        child: Center(
          child: Text(text!),
        ),
      ),
    );
  }
}
