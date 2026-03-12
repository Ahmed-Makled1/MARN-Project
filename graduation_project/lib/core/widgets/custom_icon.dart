import 'package:MARN/core/theme/app_color.dart';
import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final IconData iconData;
  const CustomIcon({super.key, required this.iconData});

  @override
  Widget build(BuildContext context) {
    return
    /// Icon
    Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColor.kPrimaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      // child: const Icon(Icons.mail_outline, color: AppColor.kWhite, size: 36),
      child: Icon(iconData, color: AppColor.kWhite, size: 36),
    );
  }
}
