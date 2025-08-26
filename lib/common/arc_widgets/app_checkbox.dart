import 'package:flutter/material.dart';

class AppCustomCheckBox extends StatefulWidget {
  final bool checked;
  final String _fieldName;
  final Function(bool) _onChange;

  const AppCustomCheckBox(
      {super.key,
      required this.checked,
      required String fieldName,
      required Function(bool) onChange})
      : _fieldName = fieldName,
        _onChange = onChange;

  @override
  AppCustomCheckBoxState createState() => AppCustomCheckBoxState();
}

class AppCustomCheckBoxState extends State<AppCustomCheckBox> {
  bool _checked = false;

  @override
  void initState() {
    _checked = widget.checked;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant AppCustomCheckBox oldWidget) {
    if (widget.checked != _checked) {
      setState(() => _checked = widget.checked);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Checkbox(
              value: widget.checked,
              onChanged: (newValue) {
                setState(() {
                  _checked = newValue ?? false;
                  widget._onChange(newValue ?? false);
                });
              }),
          const SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                widget._fieldName,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
