import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordForm extends StatefulWidget {
  const ResetPasswordForm({
    super.key,
    required this.email,
    required this.token,
  });
  final String email;
  final String token;
  @override
  State<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<ResetPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomGeneralContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text("Set New Password", style: AppTextStyles.headlineMedium),

            const SizedBox(height: 8),

            Text(
              "Resetting password for ${widget.email}",
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 30),

            /// NEW PASSWORD
            Text("New Password", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

            CustomTextFormField(
              controller: passwordController,
              hintText: "Create a password",
              prefixIcon: Icons.lock_outline,
              obscureText: obscurePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Password is required";
                }
                if (!value.contains(RegExp(r"[A-Z]"))) {
                  return "Password Must Contains at least one Upper Case";
                }

                if (!value.contains(RegExp(r"[a-z]"))) {
                  return "Password Must Contains at least one Lower Case";
                }

                if (!value.contains(RegExp(r"[0-9]"))) {
                  return "Password Must Contains at least one Number";
                }

                if (value.length < 6) {
                  return "Password must be at least 6 characters";
                }

                return null;
              },
            ),

            const SizedBox(height: 6),

            /// CONFIRM PASSWORD
            Text("Confirm Password", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

            CustomTextFormField(
              controller: confirmPasswordController,
              hintText: "Confirm your password",
              prefixIcon: Icons.lock_outline,
              obscureText: obscureConfirmPassword,
              suffixIcon: IconButton(
                icon: Icon(
                  obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
                  });
                },
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Confirm Password is required";
                }

                if (value != passwordController.text) {
                  return "Confirm Password do not match";
                }
                return null;
              },
            ),

            const SizedBox(height: 25),

            CustomGeneralButton(
              text: "Reset Password",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthCubit>().resetPassword(
                    email: widget.email,
                    token: widget.token,
                    newPassword: passwordController.text,
                    confirmPassword: confirmPasswordController.text,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
