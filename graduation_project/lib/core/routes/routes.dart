import 'package:MARN/features/auth/representation/ui/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/features/auth/representation/ui/screens/forgot_password_screen.dart';
import 'package:MARN/features/auth/representation/ui/screens/login_screen.dart';
import 'package:MARN/features/auth/representation/ui/screens/signup_screen.dart';
import 'package:MARN/features/auth/representation/ui/screens/verify_email_screen.dart';
import 'package:MARN/features/static_screens/representation/screens/faq_screen.dart';

Map<String, Widget Function(BuildContext)> routes = {
  AppRoutes.splashScreen: (context) => SplashScreen(),
  AppRoutes.loginScreen: (context) => LoginScreen(),
  AppRoutes.signUpScreen: (context) => SignUpScreen(),
  AppRoutes.verifyEmailScreen: (context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as VerifyEmailArguments;
    return VerifyEmailScreen(email: args.email);
  },
  AppRoutes.forgotPasswordScreen: (context) => ForgotPasswordScreen(),
  AppRoutes.faqScreen: (context) => FAQScreen(),
};

class VerifyEmailArguments {
  final String email;
  VerifyEmailArguments({required this.email});
}
