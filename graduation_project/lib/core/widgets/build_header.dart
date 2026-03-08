import 'package:flutter/material.dart';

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
        Text(
          title,
          
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF3D3128),
            fontSize: 32,
            fontFamily: 'Segoe UI Emoji',
            fontWeight: FontWeight.w700,
            height: 1.50,
          ),
        ),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF8B7355),
            fontSize: 16,
            fontFamily: 'Segoe UI Emoji',
            fontWeight: FontWeight.w400,
            height: 1.50,
          ),
        ),
      ],
    );
  }
}
