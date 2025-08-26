import 'package:flutter/material.dart';

class NotFound extends StatelessWidget {
  const NotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Text('No Results Found!!',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium);
  }
}
