import 'package:flutter/material.dart';

import '../../app/theme/theme.dart';

class AppDropDown extends StatefulWidget {
  final String? title;
  final List<String>? stringsArr;
  final Function(String?) onChanged;
  final String? hintText;
  final bool isValid;
  final String? errorText;

  const AppDropDown({
    super.key,
    this.title,
    this.stringsArr,
    required this.onChanged,
    this.hintText,
    required this.isValid,
    this.errorText,
  });

  @override
  State<AppDropDown> createState() => _AppDropDownState();
}

class _AppDropDownState extends State<AppDropDown> {
  String? _initialValue;
  bool _isInit = true;

  @override
  void initState() {
    if (_isInit) {
      _isInit = false;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        widget.title != null && widget.title != ''
            ? Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.title ?? '',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              )
            : Container(),
        const SizedBox(
          height: 4,
        ),
        Container(
          height: 45,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: containerBoxDecoration(context),
          child: Theme(
            data: ThemeData(canvasColor: Colors.white),
            child: DropdownButtonHideUnderline(
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: DropdownButton<String>(
                  value: _initialValue,
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: Theme.of(context).primaryColor,
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  hint: widget.hintText != null
                      ? Text(
                          widget.hintText!,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: Theme.of(context).hintColor),
                        )
                      : const Text(''),
                  onChanged: (String? selectedValue) {
                    setState(() {
                      FocusScope.of(context).requestFocus(FocusNode());
                      widget.onChanged(selectedValue);
                      _initialValue = selectedValue;
                    });
                  },
                  items: widget.stringsArr!.map((String date) {
                    return DropdownMenuItem<String>(
                      value: date,
                      child: Text(
                        date,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
        if (!widget.isValid && (widget.errorText?.isNotEmpty ?? false))
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              widget.errorText ?? '',
              style: const TextStyle(color: Colors.red),
            ),
          ),
      ],
    );
  }
}
