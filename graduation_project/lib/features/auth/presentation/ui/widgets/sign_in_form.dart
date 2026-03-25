import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/custom_divider.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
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
    return CustomGeneralContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text("Sign In", style: AppTextStyles.headlineMedium),

            const SizedBox(height: 8),

            Row(
              children: [
                Text(
                  "Don't have an account? ",
                  style: AppTextStyles.bodySmall,
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.signUpScreen);
                  },
                  child: Text("Sign up", style: AppTextStyles.bodyBold),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// EMAIL
            Text("Email Address", style: AppTextStyles.bodyLarge),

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

            /// PASSWORD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Password", style: AppTextStyles.bodyLarge),

                InkWell(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.forgotPasswordScreen,
                    );
                  },
                  child: Text("Forgot password?", style: AppTextStyles.bodyBold),
                ),
              ],
            ),

            const SizedBox(height: 8),
            CustomTextFormField(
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
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value!;
                    });
                  },
                ),
                Text("Remember me for 30 days", style: AppTextStyles.bodyBold),
              ],
            ),

            const SizedBox(height: 20),

            /// SIGN IN BUTTON
            CustomGeneralButton(
              text: "Sign In",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  debugPrint(emailController.text);
                  debugPrint(passwordController.text);
                  Navigator.pushNamed(
                    context,
                    AppRoutes.verifyEmailScreen,
                    arguments: VerifyEmailArguments(
                      email: emailController.text,
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 25),

            /// DIVIDER
            const CustomDivider(),

            const SizedBox(height: 20),

            /// SOCIAL BUTTONS
            const AllSocialButtons(),
          ],
        ),
      ),
    );
  }
}
