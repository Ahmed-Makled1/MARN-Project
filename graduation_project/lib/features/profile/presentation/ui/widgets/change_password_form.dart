import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_setting_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordForm extends StatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  State<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController currentPasswordController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  bool obscureCurrentPassword = true;
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    currentPasswordController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    currentPasswordController.dispose();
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
            Text("Change Password", style: AppTextStyles.bodySmall),
            const SizedBox(height: 30),

            /// CURRENT PASSWORD
            CustomTextFormField(
              type: CustomTextFormFieldType.password,
              controller: currentPasswordController,
              labelText: "Current Password",
              hintText: "Enter your current password",
            ),

            const SizedBox(height: 6),

            /// NEW PASSWORD
            CustomTextFormField(
              type: CustomTextFormFieldType.password,
              controller: passwordController,
              labelText: "New Password",
              hintText: "Create a New Password",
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

                if (value == currentPasswordController.text) {
                  return "New Password cannot be the same as Current Password";
                }

                return null;
              },
            ),

            const SizedBox(height: 6),

            /// CONFIRM PASSWORD
            CustomTextFormField(
              type: CustomTextFormFieldType.password,
              controller: confirmPasswordController,
              labelText: "Confirm Password",
              hintText: "Confirm your password",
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
              text: "Change Password",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  BlocProvider.of<ProfileSettingCubit>(context).changePassword(
                    currentPassword: currentPasswordController.text,
                    newPassword: passwordController.text,
                    newPasswordConfirmation: confirmPasswordController.text,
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
