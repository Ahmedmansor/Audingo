import 'package:flutter/material.dart';

class PageIndex extends StatefulWidget {
  final int length;
  final int currentIndex;
  final Color? activeColor;

  const PageIndex({super.key,
      required this.length,
      required this.currentIndex,
      this.activeColor});

  @override
  State<PageIndex> createState() => _PageIndexState();
}

class _PageIndexState extends State<PageIndex> {
  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          widget.length,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: (index == widget.currentIndex ? 16 : 8),
            height: 8,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                  Radius.circular(index == widget.currentIndex ? 8 : 4)),
              color: index == widget.currentIndex
                  ? widget.activeColor ?? Theme.of(context).primaryColor
                  : Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ));
  }
}
