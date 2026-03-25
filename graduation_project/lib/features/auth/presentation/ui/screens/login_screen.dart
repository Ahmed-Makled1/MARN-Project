import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sign_in_form.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildAppBar(context),
              const BuildHeader(
                title: 'Welcome Back!',
                subtitle: 'Access your dashboard and manage properties',
              ),
              const SignInForm(),
              const BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
