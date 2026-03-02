import 'package:flutter/material.dart';

class WelcomeBack extends StatelessWidget {
  const WelcomeBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 8,
      children: [
        Text(
          'Welcome Back!',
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
          'Access your dashboard and manage properties',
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
