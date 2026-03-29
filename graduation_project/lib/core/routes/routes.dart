import 'package:MARN/core/routes/blank_screen.dart';
import 'package:MARN/features/setting/presentation/ui/screens/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/features/static_screens/presentation/screens/about_marn_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/contact_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/error404_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/how_it_works_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/privacy_policy_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/terms_of_use_screen.dart';
import 'package:MARN/features/static_screens/presentation/screens/faq_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/forgot_password_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/login_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/signup_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/verify_email_screen.dart';
import 'package:MARN/features/auth/presentation/ui/screens/splash_screen.dart';
import 'package:MARN/features/main_layout/presentation/ui/screens/main_page.dart';

Map<String, Widget Function(BuildContext)> routes = {
  // blank screens
  AppRoutes.blankScreen: (context) => BlankScreen(),

  // static screens
  AppRoutes.aboutMarnScreen: (context) => AboutMarnScreen(),
  AppRoutes.contactScreen: (context) => ContactScreen(),
  AppRoutes.error404Screen: (context) => Error404Screen(),
  AppRoutes.faqScreen: (context) => FAQScreen(),
  AppRoutes.howItWorksScreen: (context) => HowItWorksScreen(),
  AppRoutes.privacyPolicyScreen: (context) => PrivacyPolicyScreen(),
  AppRoutes.termsOfUseScreen: (context) => TermsOfUseScreen(),

  // auth screens
  AppRoutes.splashScreen: (context) => SplashScreen(),
  AppRoutes.loginScreen: (context) => LoginScreen(),
  AppRoutes.signUpScreen: (context) => SignUpScreen(),
  AppRoutes.verifyEmailScreen: (context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as VerifyEmailArguments;
    return VerifyEmailScreen(email: args.email);
  },
  AppRoutes.forgotPasswordScreen: (context) => ForgotPasswordScreen(),

  // main screens
  AppRoutes.mainLayoutScreen: (context) {
    final args = ModalRoute.of(context)!.settings.arguments as MainLayoutArguments;
    return MainLayoutScreen(token: args.token);
  },

  // setting screens
  AppRoutes.settingScreen: (context) => SettingScreen(),
};

// arguments classes
class VerifyEmailArguments {
  final String email;
  VerifyEmailArguments({required this.email});
}
class MainLayoutArguments {
  final String token;
  MainLayoutArguments({required this.token});
}
