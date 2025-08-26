import 'package:flutter/widgets.dart';

import 'dimensions.dart';

abstract class AppPadding {
  static const EdgeInsetsGeometry all = EdgeInsets.all(
    Dimensions.dp16,
  );
  static const EdgeInsetsGeometry all24 = EdgeInsets.all(
    Dimensions.dp24,
  );
  static const EdgeInsetsGeometry allDp4 = EdgeInsets.all(
    Dimensions.dp4,
  );

  static const EdgeInsetsGeometry allWithoutTop = EdgeInsets.only(
    left: Dimensions.dp16,
    right: Dimensions.dp16,
    bottom: Dimensions.dp16,
  );

  static const EdgeInsetsGeometry allWithAdditionalTop =
      EdgeInsetsDirectional.fromSTEB(
    Dimensions.dp16,
    Dimensions.dp24,
    Dimensions.dp16,
    Dimensions.dp16,
  );

  static const EdgeInsetsGeometry allSmall = EdgeInsets.all(
    Dimensions.dp8,
  );
  static const EdgeInsetsGeometry small = EdgeInsets.all(
    Dimensions.dp12,
  );

  static const EdgeInsetsGeometry vertical = EdgeInsets.symmetric(
    vertical: Dimensions.dp16,
  );

  static const EdgeInsetsGeometry bannerTag = EdgeInsets.symmetric(
    horizontal: Dimensions.dp8,
    vertical: Dimensions.dp4,
  );

  static const EdgeInsetsGeometry horizontal =
      EdgeInsets.symmetric(horizontal: Dimensions.dp16);
  static const EdgeInsetsGeometry horizontalDouble =
      EdgeInsets.symmetric(horizontal: Dimensions.dp32);

  static const EdgeInsetsGeometry allWithSmallerVertical =
      EdgeInsetsDirectional.symmetric(
    horizontal: Dimensions.dp16,
    vertical: Dimensions.dp8,
  );

  static const EdgeInsetsGeometry listViewPadding = EdgeInsets.symmetric(
    horizontal: Dimensions.dp16,
    vertical: Dimensions.dp24,
  );

  static const EdgeInsetsGeometry verticalSmall = EdgeInsets.symmetric(
    vertical: Dimensions.dp12,
  );

  static const EdgeInsetsGeometry horizontalMaterialHalf = EdgeInsets.symmetric(
    horizontal: Dimensions.dp8,
  );

  static const EdgeInsetsGeometry horizontalSmallVerticalMaterial =
      EdgeInsets.symmetric(
    horizontal: Dimensions.dp12,
    vertical: Dimensions.dp16,
  );

  static const EdgeInsetsGeometry horizontalMaterialHalfVerticalSmallest =
      EdgeInsets.symmetric(
    horizontal: Dimensions.dp8,
    vertical: Dimensions.dp4,
  );

  static const EdgeInsetsGeometry bottom16 =
      EdgeInsets.only(bottom: Dimensions.dp16);
}
