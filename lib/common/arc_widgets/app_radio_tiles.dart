import 'package:flutter/material.dart';

class AppRadioTiles extends StatefulWidget {
  final Function(RadioModel) onChanged;
  final List<RadioModel> modelsList;

  const AppRadioTiles({
    super.key,
    required this.onChanged,
    required this.modelsList,
  });

  @override
  State<AppRadioTiles> createState() => _AppRadioTilesState();
}

class _AppRadioTilesState extends State<AppRadioTiles> {
  RadioModel? selectedRadioTile;

  setSelectedRadioTile(RadioModel val) {
    setState(() {
      selectedRadioTile = val;
      widget.onChanged(val);
    });
  }

  @override
  void initState() {
    selectedRadioTile = widget.modelsList[0];
    super.initState();
  }

  List<Widget> createRadioListUsers() {
    List<Widget> widgets = [];
    for (RadioModel radioModel in widget.modelsList) {
      widgets.add(RadioListTile(
        contentPadding: const EdgeInsets.all(0),
        value: radioModel,
        activeColor: Theme.of(context).primaryColor,
        groupValue: selectedRadioTile,
        onChanged: (val) {
          setSelectedRadioTile(val as RadioModel);
        },
        title: Text(
          radioModel.text,
        ),
      ));
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: createRadioListUsers());
  }
}

class RadioModel {
  bool? isSelected;
  final String text;

  RadioModel({this.isSelected = false, required this.text});
}
