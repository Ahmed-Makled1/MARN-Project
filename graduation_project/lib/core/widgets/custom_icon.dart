import 'package:MARN/core/utilities/app_color.dart';
import 'package:flutter/material.dart';

class CustomIcon extends StatelessWidget {
  final IconData iconData;
  const CustomIcon({super.key , required this.iconData});

  @override
  Widget build(BuildContext context) {
    return
    /// Icon
    Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.kAccentColor,
        borderRadius: BorderRadius.circular(20),
      ),
      // child: const Icon(Icons.mail_outline, color: Colors.white, size: 36),
      child: Icon(iconData, color: Colors.white, size: 36),
    );
  }
}
