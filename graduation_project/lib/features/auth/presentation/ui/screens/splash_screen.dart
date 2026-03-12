import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_gradient.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FlutterNativeSplash.remove();
    });
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.loginScreen);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColor.kTransparent,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo "M"
            Container(
              padding: EdgeInsets.all(size.width * 0.05),
              decoration: BoxDecoration(
                gradient: AppGradient.logoGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.kBlack.withValues(alpha: 0.25),
                    blurRadius: 50,
                    offset: const Offset(0, 25),
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: const Text(
                'M',
                style: AppStyle.logoMark,
              ),
            ),

            SizedBox(height: size.height * 0.05),

            // Text "MARN"
            const Text(
              'MARN',
              style: AppStyle.logoText,
            ),

            SizedBox(height: size.height * 0.02),

            // Subtitle
            const Text(
              'Find Your Perfect Home',
              textAlign: TextAlign.center,
              style: AppStyle.logoSubtitle,
            ),

            SizedBox(height: size.height * 0.05),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(AppColor.kWhite),
                const SizedBox(width: 8),
                _buildDot(AppColor.kWhite.withValues(alpha: 0.7)),
                const SizedBox(width: 8),
                _buildDot(AppColor.kWhite.withValues(alpha: 0.38)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
