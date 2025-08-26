import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';

connectionErrorToast(BuildContext context) {
  _toast(Localization.keys.internetConnectionError);
}

requestLimitToast(BuildContext context) {
  _toast(Localization.keys.limitedConnectionError);
}

unimplementedFeatureToast(BuildContext context, {Color? backgroundColor}) {
  _toast(
    Localization.keys.unimplementedFeature,
    backgroundColor: backgroundColor,
  );
}

showToast(String text) {
  _toast(text);
}

_toast(
  String text, {
  Toast length = Toast.LENGTH_LONG,
  ToastGravity gravity = ToastGravity.CENTER,
  Color? backgroundColor,
  Color? textColor,
}) =>
    Fluttertoast.showToast(
      msg: text,
      toastLength: length,
      gravity: gravity,
      backgroundColor: backgroundColor,
      textColor: textColor,
    );

errorToast(String text) {
  _toast(text,
      backgroundColor: AppColors.error, textColor: AppColors.textPrimary);
}

successToast(String text) {
  _toast(text,
      backgroundColor: AppColors.white, textColor: AppColors.textPrimary);
}
