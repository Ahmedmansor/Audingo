import 'package:flutter/material.dart';

const Color _iconColor = Colors.black;

class SearchBar extends StatelessWidget {
  final TextEditingController controller;

  const SearchBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: _iconColor),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Navigator.of(context).pop();
                },
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  cursorColor: _iconColor,
                  keyboardType: TextInputType.text,
                  textInputAction: TextInputAction.done,
                  style: const TextStyle(color: _iconColor),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                    hintText: "Search...",
                    hintStyle: TextStyle(color: _iconColor),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(Icons.search,
                    color: _iconColor, semanticLabel: 'search'),
              ),
            ],
          ),
        ),
        Divider(thickness: 2, color: Theme.of(context).primaryColor, height: 2),
      ],
    );
  }
}
