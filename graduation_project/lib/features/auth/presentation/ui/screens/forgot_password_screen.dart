import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/forgot_password_form.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
                title: 'Forgot Your Password?',
                subtitle: 'No worries! We\'ll send you reset instructions',
              ),
              ForgotPasswordForm(),
              const BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
