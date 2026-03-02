import 'package:MARN/core/uitels/app_color.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/auth/representation/ui/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MARN',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.kLightBrownColor, AppColors.kAccentColor],
            ),
          ),
          child: child,
        );
      },
      home: const SplashScreen(),
    );
  }
}
