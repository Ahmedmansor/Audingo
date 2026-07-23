import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class EmptySpaceForTheNavBar extends StatelessWidget {
  const EmptySpaceForTheNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gaps.dp48,
        Gaps.dp48,
      ],
    );
  }
}
