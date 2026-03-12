import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "Or continue with",
            style: AppStyle.body.copyWith(color: AppColor.kSecondaryTextColor),
          ),
        ),

        const Expanded(child: Divider()),
      ],
    );
  }
}
