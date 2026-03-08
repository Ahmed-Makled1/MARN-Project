import 'package:MARN/core/utilities/app_color.dart';
import 'package:MARN/features/auth/representation/ui/screens/forgot_password_screen.dart';
import 'package:MARN/features/auth/representation/ui/screens/signup_screen.dart';
import 'package:MARN/features/auth/representation/ui/screens/verify_email_screen.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/app_text_field.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/custom_divider.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/form_container.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/primary_button.dart';
import 'package:flutter/material.dart';

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool rememberMe = false;
  bool obscurePassword = true;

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
              "Sign In",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.kPrimaryColor,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Text(
                  "Don't have an account? ",
                  style: TextStyle(color: AppColors.kSecondaryColor),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Sign up",
                    style: TextStyle(color: AppColors.kAccentColor),
                  ),
                ),
              ],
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

            /// PASSWORD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Password",
                  style: TextStyle(color: AppColors.kPrimaryColor),
                ),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(color: AppColors.kAccentColor),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            AppTextField(
              controller: passwordController,
              hintText: "Enter your password",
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

                if (value.length < 6) {
                  return "Password must be at least 6 characters";
                }

                return null;
              },
            ),

            const SizedBox(height: 15),

            /// REMEMBER ME
            Row(
              children: [
                Checkbox(
                  value: rememberMe,

                  activeColor: AppColors.kAccentColor,

                  onChanged: (value) {
                    setState(() {
                      rememberMe = value!;
                    });
                  },
                ),

                const Text(
                  "Remember me for 30 days",
                  style: TextStyle(color: AppColors.kSecondaryColor),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// SIGN IN BUTTON
            PrimaryButton(
              text: "Sign In",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  print(emailController.text);
                  print(passwordController.text);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          VerifyEmailScreen(email: emailController.text),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 25),

            /// DIVIDER
            CustomDivider(),

            const SizedBox(height: 20),

            /// SOCIAL BUTTONS
            AllSocialButtons(),
          ],
        ),
      ),
    );
  }
}
