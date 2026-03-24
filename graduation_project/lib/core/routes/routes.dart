import 'package:MARN/features/auth/presentation/ui/screens/splash_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/screens/main_page.dart';
import 'package:MARN/features/static_screens/presentation/screens/error404_screen.dart';
import 'package:flutter/material.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/features/auth/presentation/ui/screens/forgot_password_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/login_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/signup_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/verify_email_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/faq_screen.dart';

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
  AppRoutes.error404Screen: (context) => Error404Screen(),
  AppRoutes.mainPage: (context) => MainPage(),
};

class VerifyEmailArguments {
  final String email;
  VerifyEmailArguments({required this.email});
}
