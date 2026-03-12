import 'package:MARN/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class CustomGeneralButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const CustomGeneralButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.kPrimaryColor,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),

        onPressed: onPressed,

        child: Text(
          text,
          style: const TextStyle(color: AppColor.kWhite, fontSize: 16),
        ),
      ),
    );
  }
}
