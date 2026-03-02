import 'package:flutter/material.dart';
import 'package:graduation_project/core/widgets/build_appbar.dart';
import 'package:graduation_project/features/auth/representation/ui/widgets/welcome_back.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
