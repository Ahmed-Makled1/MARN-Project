import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';

class BuildHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const BuildHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Text(title, textAlign: TextAlign.center, style: AppStyle.logoTextSmall),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppStyle.logoSubtitle.copyWith(color: AppColor.kLogoText),
        ),
      ],
    );
  }
}
