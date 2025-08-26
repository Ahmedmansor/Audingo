import 'package:flutter/material.dart';

extension SchemeColors on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
