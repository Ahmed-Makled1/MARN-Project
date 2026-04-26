import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
                Text("Don't have an account? ", style: AppTextStyles.bodySmall),
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.signUpScreen);
                  },
                  child: Text("Sign up", style: AppTextStyles.bodyBold),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// EMAIL
            CustomTextFormField(
              type: CustomTextFormFieldType.email,
              controller: emailController,
              labelText: "Email Address",
              hintText: "you@example.com",
            ),

            const SizedBox(height: 20),

            /// Forgot PASSWORD
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Password", style: AppTextStyles.bodyLarge),
                InkWell(
                  onTap: () {
                    context.push(AppRoutes.forgotPasswordScreen);
                  },
                  child: Text(
                    "Forgot password?",
                    style: AppTextStyles.bodyBold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // PASSWORD
            CustomTextFormField(
              type: CustomTextFormFieldType.password,
              controller: passwordController,
              hintText: "Enter your password",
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
                  context.read<AuthCubit>().login(
                    email: emailController.text,
                    password: passwordController.text,
                    rememberMe: rememberMe,
                    context: context,
                  );
                }
              },
            ),

            const SizedBox(height: 25),

            /// DIVIDER
            const CustomDivider(text: "Or continue with"),

            const SizedBox(height: 20),

            /// SOCIAL BUTTONS
            const AllSocialButtons(),
          ],
        ),
      ),
    );
  }
}
