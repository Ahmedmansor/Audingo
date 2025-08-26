import 'package:flutter/material.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/image_paths.dart';

class ScaffoldBackButton extends StatelessWidget {
  final Color? fontColor;
  final VoidCallback? onPressed;

  const ScaffoldBackButton({
    super.key,
    this.fontColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onPressed?.call();
        Navigator.pop(context);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            ImagePaths.backButton,
            color: fontColor ?? Colors.black,
            fit: BoxFit.contain,
            width: 18,
            height: 18,
          ),
          const SizedBox(width: 5),
          Text(
            "back_button",
            style: context.textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}
