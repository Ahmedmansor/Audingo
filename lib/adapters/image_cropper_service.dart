import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';

@injectable
class ImageCropperService {
  Future<XFile?> cropImage(
    String imagePath, {
    CropAspectRatio? aspectRatio,
  }) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imagePath,
      aspectRatio: aspectRatio ?? const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: Localization.keys.cropImage,
          toolbarColor: Colors.black,
          toolbarWidgetColor: Colors.white,
          activeControlsWidgetColor: AppColors.primary,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: Localization.keys.cropImage,
          aspectRatioLockEnabled: true,
        ),
      ],
    );

    return croppedFile != null ? XFile(croppedFile.path) : null;
  }

  static final CropAspectRatio cardAspectRatio =
      CropAspectRatio(ratioX: 3.37, ratioY: 2.125);
  static final CropAspectRatio profileAspectRatio =
      CropAspectRatio(ratioX: 1, ratioY: 1);
}
