import 'package:MARN/core/utilities/app_color.dart';
import 'package:MARN/features/auth/representation/ui/widgets/app_text_field.dart';
import 'package:MARN/features/auth/representation/ui/widgets/form_container.dart';
import 'package:MARN/features/auth/representation/ui/widgets/primary_button.dart';
import 'package:MARN/features/auth/representation/ui/widgets/social_button.dart';
import 'package:flutter/material.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool termsAndServices = false;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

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
              "Create Account",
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
                  "Already have an account? ",
                  style: TextStyle(color: AppColors.kSecondaryColor),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Sign In",
                    style: TextStyle(color: AppColors.kAccentColor),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// First name
            const Text(
              "First Name",
              style: TextStyle(color: AppColors.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            AppTextField(
              controller: firstNameController,
              hintText: "First name",
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "First Name is required";
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            /// Last name
            const Text(
              "Last Name",
              style: TextStyle(color: AppColors.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            AppTextField(
              controller: lastNameController,
              hintText: "Sir name",
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Last Name is required";
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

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
            const Text(
              "Password",
              style: TextStyle(color: AppColors.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            AppTextField(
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

                if (value.length < 6) {
                  return "Password must be at least 6 characters";
                }

                return null;
              },
            ),

            const SizedBox(height: 20),

            /// CONFIRM PASSWORD
            const Text(
              "Confirm Password",
              style: TextStyle(color: AppColors.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            AppTextField(
              controller: confirmPasswordController,
              hintText: "Re-enter your password",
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

                if (value.length < 6) {
                  return "Confirm Password must be at least 6 characters";
                }

                if (value != passwordController.text) {
                  return "Confirm Password do not match";
                }
                return null;
              },
            ),

            const SizedBox(height: 15),

            /// Terms and services
            Row(
              children: [
                Checkbox(
                  value: termsAndServices,
                  activeColor: AppColors.kAccentColor,
                  onChanged: (value) {
                    setState(() {
                      termsAndServices = value!;
                    });
                  },
                ),
                Expanded(
                  child: Wrap(
                    children: [
                      const Text(
                        "I agree to the ",
                        style: TextStyle(color: AppColors.kSecondaryColor),
                      ),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Terms of Service
                        },
                        child: const Text(
                          "Terms of Service",
                          style: TextStyle(
                            color: AppColors.kPrimaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      const Text(
                        " and ",
                        style: TextStyle(color: AppColors.kSecondaryColor),
                      ),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Privacy Policy
                        },
                        child: const Text(
                          "Privacy Policy",
                          style: TextStyle(
                            color: AppColors.kPrimaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            termsAndServices
                ? const SizedBox()
                : Row(
                    children: const [
                      Icon(
                        Icons.info_outline,
                        color: Colors.orangeAccent,
                        size: 18,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Please accept the terms to continue.",
                        style: TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 20),

            /// SIGN IN BUTTON
            PrimaryButton(
              text: "Sign Up",
              onPressed: () {
                if (_formKey.currentState!.validate() && termsAndServices) {
                  print(firstNameController.text);
                  print(lastNameController.text);
                  print(emailController.text);
                  print(passwordController.text);
                  print(confirmPasswordController.text);
                }
              },
            ),

            const SizedBox(height: 25),

            /// DIVIDER
            Row(
              children: const [
                Expanded(child: Divider()),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    "Or continue with",
                    style: TextStyle(color: AppColors.kSecondaryColor),
                  ),
                ),

                Expanded(child: Divider()),
              ],
            ),

            const SizedBox(height: 20),

            /// SOCIAL BUTTONS
            Row(
              children: [
                SocialButton(
                  icon: Icons.g_mobiledata,
                  text: "Google",
                  onPressed: () {},
                ),

                const SizedBox(width: 12),

                SocialButton(
                  icon: Icons.facebook,
                  text: "Facebook",
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
