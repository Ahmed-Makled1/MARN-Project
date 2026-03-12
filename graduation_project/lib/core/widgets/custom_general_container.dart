import 'package:MARN/core/theme/app_color.dart';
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
        color: AppColor.kWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: const Offset(0, 5),
            color: AppColor.kBlack.withValues(alpha: 0.12),
          ),
        ],
      ),

      child: child,
    );
  }
}
