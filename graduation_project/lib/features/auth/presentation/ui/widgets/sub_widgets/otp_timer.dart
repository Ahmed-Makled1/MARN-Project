import 'dart:async';
import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';

class OtpTimer extends StatefulWidget {
  const OtpTimer({super.key});

  @override
  State<OtpTimer> createState() => _OtpTimerState();
}

class _OtpTimerState extends State<OtpTimer> {
  int seconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() {
          seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return seconds > 0
        ? Text(
            "Resend OTP in ${seconds}s",
            style: AppStyle.body.copyWith(color: AppColor.kSecondaryTextColor),
          )
        : TextButton(
            child: const Text("Resend Code"),
            onPressed: () {
              seconds = 60;
              startTimer();
            },
          );
  }
}
