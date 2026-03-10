import 'package:MARN/core/utilities/app_color.dart';
import 'package:flutter/material.dart';

class CustomGeneralContainer extends StatelessWidget {
  const CustomGeneralContainer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      width: width > 500 ? 420 : double.infinity,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: AppColors.kWhiteColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, 5),
            color: Colors.black12,
          ),
        ],
      ),

      child: child,
    );
  }
}
