import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/resources/image_paths.dart';

class ShowPinButton extends StatefulWidget {
  final Function(bool) onChanged;

  const ShowPinButton({super.key, required this.onChanged});

  @override
  State<ShowPinButton> createState() => _ShowPinButtonState();
}

class _ShowPinButtonState extends State<ShowPinButton> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        setState(() {
          isHidden = !isHidden;
          widget.onChanged(isHidden);
        });
      },
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: AppColors.subhead,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 30,
            height: 35,
            child:
                Image.asset(isHidden ? ImagePaths.eye : ImagePaths.eyeClosed),
          ),
          const SizedBox(width: 8),
          Text(
            isHidden ? "show_pin" : "hide_pin",
            style: Theme.of(context).textTheme.titleSmall!,
          ),
        ],
      ),
    );
  }
}
