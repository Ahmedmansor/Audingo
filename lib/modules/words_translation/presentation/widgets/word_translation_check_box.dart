import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';

class WordTranslationCheckBox extends StatelessWidget {
  const WordTranslationCheckBox(
      {super.key, required this.value, required this.onChanged});

  final bool value;
  final void Function(bool?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Transform.scale(
        scale: 1,
        child: Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.black,
          side: WidgetStateBorderSide.resolveWith(
            (states) => const BorderSide(color: AppColors.primary, width: 2),
          ),
          visualDensity: VisualDensity.comfortable,
          // autofocus: true,
          checkColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
      ),
    );
  }
}
