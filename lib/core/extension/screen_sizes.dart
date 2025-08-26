import 'package:flutter/material.dart';

extension ScreenSize on BuildContext {
  double get getWidth => MediaQuery.of(this).size.width;

  double get getHeight => MediaQuery.of(this).size.height;

  double get getAccurateScreenHeight =>
      MediaQuery.of(this).size.height -
      MediaQuery.of(this).viewInsets.bottom -
      MediaQuery.of(this).padding.top -
      32;

  double get getAccurateScreenWidth =>
      getWidth -
      MediaQuery.of(this).viewInsets.left -
      MediaQuery.of(this).viewInsets.right -
      MediaQuery.of(this).padding.right -
      MediaQuery.of(this).padding.left;

  double getWidthPercentagePadding(num ratio) {
    return (ratio * getWidth) / 100;
  }

  double getHeightPercentagePadding(num ratio) {
    return (ratio * MediaQuery.of(this).size.height) / 100;
  }

  bool get isSmallScreen => getWidth <= 1100 && getWidth <= 800;
}
