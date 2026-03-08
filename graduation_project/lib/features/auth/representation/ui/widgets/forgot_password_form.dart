import 'package:MARN/core/utilities/app_color.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/app_text_field.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/form_container.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/primary_button.dart';
import 'package:flutter/material.dart';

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
    return FormContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            const Text(
              "Reset Your Password",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.kPrimaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Enter your email to receive reset instructions",
              style: TextStyle(color: AppColors.kSecondaryColor),
            ),

            const SizedBox(height: 30),

            /// EMAIL
            const Text(
              "Email Address",
              style: TextStyle(color: AppColors.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            AppTextField(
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
            PrimaryButton(
              text: "Send Rest Link",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  print(emailController.text);
                }
              },
            ),

            const SizedBox(height: 25),

            Container(
              height: 100,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: ShapeDecoration(
                color: AppColors.kAccentOverlay19,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1.6,
                    color: AppColors.kAccentOverlay19,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "● Reset link valid for 24 hours",
                    style: TextStyle(color: AppColors.kPrimaryColor),
                  ),
                  Text(
                    "● Secure password recovery",
                    style: TextStyle(color: AppColors.kPrimaryColor),
                  ),
                  Text(
                    "● Access restored in minutes",
                    style: TextStyle(color: AppColors.kPrimaryColor),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Text(
                  "Remember your password? ",
                  style: TextStyle(color: AppColors.kSecondaryColor),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    " Sign in",
                    style: TextStyle(color: AppColors.kAccentColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
