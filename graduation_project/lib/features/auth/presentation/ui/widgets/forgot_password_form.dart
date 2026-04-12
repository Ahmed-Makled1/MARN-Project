import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CustomGeneralContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text("Reset Password", style: AppTextStyles.headlineMedium),

            const SizedBox(height: 8),

            Text(
              "Enter your email to receive reset instructions",
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 30),

            /// EMAIL
            Text("Email Address", style: AppTextStyles.bodyBold),

            const SizedBox(height: 8),

            CustomTextFormField(
              controller: emailController,
              hintText: "you@example.com",
              prefixIcon: Icons.email_outlined,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                }

                if (!RegExp(
                  r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                ).hasMatch(value)) {
                  return "Enter a valid email";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            /// SIGN IN BUTTON
            CustomGeneralButton(
              text: "Send Rest Link",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<AuthCubit>().forgotPassword(
                    email: emailController.text,
                  );
                }
              },
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: ShapeDecoration(
                color: AppColors.primary.withAlpha(30),
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1.6,
                    color: AppColors.primary.withAlpha(60),
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "● Reset link valid for 24 hours",
                    style: AppTextStyles.bodyBold,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "● Secure password recovery",
                    style: AppTextStyles.bodyBold,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "● Access restored in minutes",
                    style: AppTextStyles.bodyBold,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Text(
                  "Remember your password? ",
                  style: AppTextStyles.bodySmall,
                ),
                InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Text(" Sign in", style: AppTextStyles.bodyBold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
