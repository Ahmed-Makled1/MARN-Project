import 'package:flutter/material.dart';
import 'package:MARN/core/utilities/app_color.dart';

class PrimaryButton extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({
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
          backgroundColor: AppColors.kAccentColor,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),

        onPressed: onPressed,

        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.kWhiteColor,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}