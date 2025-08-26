import 'dart:developer';

import 'package:audingo/core/error_handler/failure.dart';

class BorderLog {
  final String message;
  final String name;

  BorderLog(this.message, [this.name = '']) {
    String topLine = '┏';
    if (name.isNotEmpty) {
      topLine += '━' * 5;
      topLine += ' $name ';
      topLine += '━' * (message.length - name.length - 5);
    } else {
      topLine += '━' * (message.length + 2);
    }
    topLine += '┓';
    String bottomLine = '┗';
    bottomLine += '━' * (message.length + 2);
    bottomLine += '┛';

    log(topLine);
    log('┃ $message ┃');
    log(bottomLine);
  }

  BorderLog.failure(Failure f)
      : name = 'FAILURE',
        message = f.message;
}

void tryLog(String? message) {
  try {
    log(message!);
  } catch (e) {
    //do nothing
  }
}
