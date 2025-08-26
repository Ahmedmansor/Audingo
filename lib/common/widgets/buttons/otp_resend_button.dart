import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/gaps.dart';

class ResendController {
  static const _initial = 50;

  void dispose() => _timer?.cancel();

  ValueNotifier<int> secondsRemaining = ValueNotifier(0);
  Timer? _timer;

  /// starts the countdown timer
  void start() {
    secondsRemaining.value = _initial;
    Fluttertoast.showToast(
      msg: Localization.keys.codeSent,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.SNACKBAR,
      timeInSecForIosWeb: 3,
      textColor: Colors.white,
      fontSize: 12.0,
    );
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (secondsRemaining.value == 0) {
        timer.cancel();
      } else {
        secondsRemaining.value--;
      }
    });
  }
}

class ResendButton extends StatefulWidget {
  final VoidCallback onResend;
  final ResendController controller;

  const ResendButton(
      {super.key, required this.onResend, required this.controller});

  @override
  State<ResendButton> createState() => _ResendButtonState();
}

class _ResendButtonState extends State<ResendButton> {

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.controller.secondsRemaining,
      builder: (BuildContext context, seconds, Widget? child) {
        return Row(
          children: [
            FittedBox(
              fit: BoxFit.fitWidth,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    seconds <= 0
                        ? Localization.keys.didNotGetCode
                        : Localization.keys.didNotReceiveCode,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: AppColors.greyForSmallText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Gaps.dp2,
                  if (seconds != 0)
                    Text(
                      (seconds < 10 ? '0:0' : '0:') + seconds.toString(),
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                            color: AppColors.black,
                             fontWeight: FontWeight.w400,
                          ),
                    ),
                  if (seconds == 0) ...[
                    Gaps.dp4,
                    GestureDetector(
                      onTap: seconds == 0 ? widget.onResend : null,
                      child: Text(
                        Localization.keys.resend,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.black,
                              // decoration: TextDecoration.underline,
                            ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
