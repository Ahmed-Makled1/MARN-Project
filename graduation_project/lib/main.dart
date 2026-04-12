import 'package:MARN/core/routes/app_router.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/theme/app_gradient.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessaging.instance.requestPermission();
  await SharedPreferencesHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      title: 'MARN',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: AppGradient.primaryGradient,
          ),
          child: child,
        );
      },
    );
  }
}
