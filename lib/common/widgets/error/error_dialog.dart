import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';

part 'error_dialog.freezed.dart';

void showErrorDialog(BuildContext context, ErrorDialogArgs args) {
  showDialog(
    context: context,
    builder: (context) => ErrorDialog(args: args),
  );
}

@freezed
class ErrorDialogArgs with _$ErrorDialogArgs {
  const factory ErrorDialogArgs({
    required String description,
    void Function()? onOk,
    String? confirmText,
    String? title,
  }) = _ErrorDialogArgs;
}

class ErrorDialog extends StatelessWidget {
  final ErrorDialogArgs args;

  const ErrorDialog({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(args.title ?? Localization.keys.oops,
          style: context.textTheme.titleLarge),
      content: Text(args.description),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            args.onOk?.call();
          },
          child: Text(args.confirmText ?? Localization.keys.ok),
        ),
      ],
    );
  }
}
