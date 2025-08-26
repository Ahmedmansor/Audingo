import 'package:fimber/fimber.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@injectable
class ImageCompressionService {
  Future<XFile?> compressImage(XFile file, {int quality = 50}) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final targetPath =
          '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      final compressedFile = await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: quality,
        format: CompressFormat.jpeg,
      );

      return compressedFile;
    } catch (e) {
      Fimber.e('Compression error: $e');
      return null;
    }
  }
}
