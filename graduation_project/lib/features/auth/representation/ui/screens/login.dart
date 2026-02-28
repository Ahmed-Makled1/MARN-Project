import 'package:flutter/material.dart';
import 'package:graduation_project/core/widgets/build_appbar.dart';
class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildAppBar(context),
        ],
      )
    );
  }
}
