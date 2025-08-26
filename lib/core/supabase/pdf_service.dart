import 'dart:io';

import 'package:fimber/fimber.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/components/screen_app_bar.dart';
import 'package:audingo/core/error_handler/failure.dart';
import 'package:audingo/core/network/dio/services/supabase_storage_bucket.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/localization/localization.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

@injectable
class PdfService {
  final SupabaseStorageBucket _storageBucket;

  PdfService(this._storageBucket);

  /// Downloads a PDF file from Supabase storage and returns the local file path
  Result<String> downloadPdf(String fileName, String url) async {
    try {
      // Get the temporary directory to store the downloaded file
      final tempDir = await getTemporaryDirectory();
      final localPath = '${tempDir.path}/$fileName';

      // Check if file already exists locally
      final localFile = File(localPath);
      if (await localFile.exists()) {
        Fimber.d('PDF already exists locally: $localPath');
        return Right(localPath);
      }

      Fimber.d('Downloading PDF from Supabase: $fileName');
      Fimber.d('Using bucket: ${_storageBucket.config.name}');

      try {
        // Download the file from Supabase using the instance client
        final bytes = await Supabase.instance.client.storage
            .from(_storageBucket.config.name)
            .download(fileName);

        Fimber.d('Downloaded ${bytes.length} bytes');

        // Write the file to local storage
        await localFile.writeAsBytes(bytes);
        Fimber.d('PDF saved to: $localPath');
        return Right(localPath);
      } catch (downloadError) {
        Fimber.d('Direct download failed, trying URL approach: $downloadError');

        // Fallback: Try to get the public URL and download via HTTP
        Fimber.d('Trying public URL: $url');

        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          await localFile.writeAsBytes(response.bodyBytes);
          Fimber.d('PDF downloaded via URL: $localPath');
          return Right(localPath);
        } else {
          throw Exception('Failed to download via URL: ${response.statusCode}');
        }
      }
    } catch (e) {
      Fimber.d('Error downloading PDF: $e');
      return Left(Failure.unknown);
    }
  }

  /// Opens a PDF file in a new screen
  void openPdf(BuildContext context, String filePath) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => PdfViewerScreen(filePath: filePath),
      ),
    );
  }

  /// Opens a PDF file from Supabase by downloading it first
  Future<void> openPdfFromSupabase(BuildContext context,
      String fileName,
      String url,) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    final result = await downloadPdf(fileName, url);

    // Check if context is still mounted before using it
    if (!context.mounted) return;

    // Hide loading dialog
    Navigator.of(context).pop();

    result.fold(
      (failure) {
        // Show error message
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to load PDF: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      (filePath) {
        if (context.mounted) {
          openPdf(context, filePath);
        }
      },
    );
  }

  /// Opens a specific PDF file from Supabase
  Future<void> openPdfFile(
    BuildContext context,
    String fileName,
    String url,
  ) async {
    await openPdfFromSupabase(context, fileName, url);
  }
}

class PdfViewerScreen extends StatelessWidget {
  final String filePath;

  const PdfViewerScreen({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    Fimber.d('PdfViewerScreen: Loading PDF from path: $filePath');

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: ScreenAppBar(Localization.keys.termsAndConditions),
      body: Container(
        color: Colors.white,
        child: SfPdfViewer.file(
          File(filePath),
          onDocumentLoaded: (PdfDocumentLoadedDetails details) {
            // PDF loaded successfully
          },
          onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error loading PDF: ${details.error}'),
                backgroundColor: Colors.red,
              ),
            );
          },
        ),
      ),
    );
  }
}
