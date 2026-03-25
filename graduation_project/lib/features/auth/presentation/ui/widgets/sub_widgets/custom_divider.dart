import 'package:MARN/core/theme/app_text_styles.dart';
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
          child: Text("Or continue with", style: AppTextStyles.bodyLarge),
        ),

        const Expanded(child: Divider()),
      ],
    );
  }
}
