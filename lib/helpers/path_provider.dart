import 'dart:io';

import 'package:path_provider/path_provider.dart';

Future<Directory> getAssetsDirectory() async {
  if (Platform.isAndroid) {
    return getTemporaryDirectory();
  } else {
    return getLibraryDirectory();
  }
}
