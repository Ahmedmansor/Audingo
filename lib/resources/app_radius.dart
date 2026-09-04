import 'package:flutter/widgets.dart';
import 'package:audingo/resources/dimensions.dart';

abstract class AppRadius {
  static const RoundedRectangleBorder thin =
      RoundedRectangleBorder(borderRadius: dp2);

  static const BorderRadius dp2 =
      BorderRadius.all(Radius.circular(Dimensions.dp2));

  static const RoundedRectangleBorder small =
      RoundedRectangleBorder(borderRadius: dp15);

  static const BorderRadius dp15 =
      BorderRadius.all(Radius.circular(Dimensions.dp15));

  static const BorderRadius dp12 =
      BorderRadius.all(Radius.circular(Dimensions.dp12));

  static const BorderRadius dp30 =
      BorderRadius.all(Radius.circular(Dimensions.dp30));
  static const BorderRadius dp32 =
  BorderRadius.all(Radius.circular(Dimensions.dp32));
  static const BorderRadius dp64 =
  BorderRadius.all(Radius.circular(Dimensions.dp64));
  static const BorderRadius dp16 =
      BorderRadius.all(Radius.circular(Dimensions.dp16));

  static const BorderRadius dp8 =
      BorderRadius.all(Radius.circular(Dimensions.dp8));

  static const BorderRadius dp8Top = BorderRadius.only(
      topRight: Radius.circular(Dimensions.dp8),
      topLeft: Radius.circular(Dimensions.dp8));

  static const BorderRadius dp4 =
      BorderRadius.all(Radius.circular(Dimensions.dp4));

  static const BorderRadius dp20 =
      BorderRadius.all(Radius.circular(Dimensions.dp20));

  static const dp12Top = BorderRadius.only(
    topLeft: Radius.circular(Dimensions.dp12),
    topRight: Radius.circular(Dimensions.dp12),
  );

  static const dp16Top = BorderRadius.vertical(
    top: Radius.circular(Dimensions.dp16),
  );

  static const dp12Bottom = BorderRadius.only(
    bottomLeft: Radius.circular(Dimensions.dp12),
    bottomRight: Radius.circular(Dimensions.dp12),
  );

  // Convenient radius aliases
  static const BorderRadius r4 = dp4;
  static const BorderRadius r8 = dp8;
  static const BorderRadius r12 = dp12;
  static const BorderRadius r15 = dp15;
  static const BorderRadius r16 = dp16;
  static const BorderRadius r20 = dp20;
  static const BorderRadius r30 = dp30;
  static const BorderRadius r32 = dp32;
  static const BorderRadius r64 = dp64;
}

