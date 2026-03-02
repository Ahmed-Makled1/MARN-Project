import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/features/auth/representation/ui/widgets/welcome_back.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [buildAppBar(context), WelcomeBack()],
        ),
      ),
    );
  }
}
