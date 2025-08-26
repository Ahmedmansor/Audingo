import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/buttons/custom_general_button.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';

typedef TimeSelectedCallback = void Function(DateTime selectedTime);

void showTimePickerPopup({
  required BuildContext context,
  required String title,
  String? subtitle,
  DateTime? initialTime,
  required TimeSelectedCallback onTimeSelected,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    enableDrag: false,
    isScrollControlled: true,
    builder: (context) {
      return TimePickerBottomSheet(
        title: title,
        subtitle: subtitle,
        initialTime: initialTime,
        onTimeSelected: onTimeSelected,
      );
    },
  );
}

class TimePickerBottomSheet extends StatefulWidget {
  final String title;
  final String? subtitle;
  final DateTime? initialTime;
  final TimeSelectedCallback onTimeSelected;

  const TimePickerBottomSheet({
    super.key,
    required this.title,
    this.subtitle,
    this.initialTime,
    required this.onTimeSelected,
  });

  @override
  State<TimePickerBottomSheet> createState() => _TimePickerBottomSheetState();
}

class _TimePickerBottomSheetState extends State<TimePickerBottomSheet> {
  late DateTime _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialTime ?? DateTime.now();
  }

  void _onTimeChanged(DateTime time) {
    _selectedTime = time;
  }

  void _onSave() {
    widget.onTimeSelected(_selectedTime);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context)
              .viewInsets
              .bottom, // Avoid keyboard overlap
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          margin:
              const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 37),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.title,
                    style: context.textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const SvgAsset(ImagePaths.icCloseModalBottomSheet),
                  ),
                ],
              ),
              if (widget.subtitle?.isNotEmpty == true)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    widget.subtitle!,
                    style: context.textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColors.greyForText,
                    ),
                  ),
                ),
              Gaps.dp24,
              SizedBox(
                height: 200,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  use24hFormat: false,
                  initialDateTime: _selectedTime,
                  onDateTimeChanged: _onTimeChanged,
                  itemExtent: 50,
                ),
              ),
              Gaps.dp24,
              SizedBox(
                width: double.infinity,
                child: CustomGeneralButton(
                  height: 48,
                  title: Localization.keys.save,
                  onPressed: _onSave,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
