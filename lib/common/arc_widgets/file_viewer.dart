import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:audingo/common/arc_widgets/app_toast.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/resources/image_paths.dart';
import 'package:open_file/open_file.dart';

class FileViewer extends StatefulWidget {
  final PlatformFile file;
  final void Function() clearFile;

  const FileViewer({
    super.key,
    required this.file,
    required this.clearFile,
  });

  @override
  State<FileViewer> createState() => _FileViewerState();
}

class _FileViewerState extends State<FileViewer> {
  void openFile() async {
    final openResult = await OpenFile.open(widget.file.path);
    if (openResult.type.index == 2) {
      AppToast.showToastMessage(text: openResult.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (widget.file.extension == 'xlsx' ||
            widget.file.extension == 'csv' ||
            widget.file.extension == 'xslt')
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Image.asset(ImagePaths.excelIcon, width: 24, scale: 1),
          ),
        Expanded(
          child: Wrap(
            children: [
              Text('${widget.file.name}  '),
              Text('${(widget.file.size / 1000).toStringAsFixed(2)} KB'),
            ],
          ),
        ),
        Row(
          children: [
            TextButton(
              onPressed: openFile,
              child: Text('Open', style: context.textTheme.labelLarge),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: widget.clearFile,
              child: Text(
                'Cancel',
                style: context.textTheme.labelLarge,
              ),
            ),
          ],
        )
      ],
    );
  }
}
