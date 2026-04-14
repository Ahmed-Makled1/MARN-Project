import 'dart:async';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_gradient.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/utilities/local_storage_variables.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    final expiration = SharedPreferencesHelper.getString(
      LocalStorageVariables.expiration,
    );

    if (expiration != null &&
        DateTime.parse(expiration).isBefore(DateTime.now())) {
      await SharedPreferencesHelper.clear();
    }

    final token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );

    if (!mounted) return;

    if (token != null) {
      Future.delayed(Duration.zero, () {
        if (mounted) {
          context.go(AppRoutes.mainLayoutScreen);
        }
      });
    } else {
      Future.delayed(Duration.zero, () {
        if (mounted) {
          context.go(AppRoutes.loginScreen);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo "M"
            Container(
              padding: EdgeInsets.all(size.width * 0.02),
              decoration: BoxDecoration(
                gradient: AppGradient.logoGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.black.withAlpha(64), // 0.25 alpha
                    blurRadius: 50,
                    offset: const Offset(0, 25),
                    spreadRadius: -12,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "assets/images/logo_outline.png",
                  fit: BoxFit.cover,
                  height: 100,
                  width: 100,
                ),
              ),
            ),

            SizedBox(height: size.height * 0.05),

            // Text "MARN"
            Text('MARN', style: AppTextStyles.logoText),

            SizedBox(height: size.height * 0.02),

            // Subtitle
            Text(
              'Find Your Perfect Home',
              textAlign: TextAlign.center,
              style: AppTextStyles.logoSubtitle,
            ),

            SizedBox(height: size.height * 0.05),

            // Dots indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDot(AppColors.primary),
                const SizedBox(width: 8),
                _buildDot(AppColors.primaryLight),
                const SizedBox(width: 8),
                _buildDot(AppColors.primarySoft),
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
