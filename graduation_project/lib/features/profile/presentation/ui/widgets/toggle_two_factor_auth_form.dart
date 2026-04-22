import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_setting_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToggleTwoFactorAuthForm extends StatefulWidget {
  const ToggleTwoFactorAuthForm({super.key});

  @override
  State<ToggleTwoFactorAuthForm> createState() =>
      _ToggleTwoFactorAuthFormState();
}

class _ToggleTwoFactorAuthFormState extends State<ToggleTwoFactorAuthForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController passwordController;
  bool obscurePassword = true;

  bool isTwoFactorAuthenticationEnabled = SharedPreferencesHelper.getBool(
    LocalStorageVariables.requiresTwoFactor,
  )!;

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    passwordController.dispose();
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
            Text(
              "Add an extra layer of security to your account",
              style: AppTextStyles.headlineSmall,
            ),

            const SizedBox(height: 8),

            Text(
              isTwoFactorAuthenticationEnabled
                  ? "Two-Factor Authentication is Enabled.Enter your password to disable it"
                  : "Two-Factor Authentication is Disabled.Enter your password to enable it",
              style: AppTextStyles.bodyMedium,
            ),
            const SizedBox(height: 18),

            /// Password Field
            Text("Password", style: AppTextStyles.bodyLarge),
            const SizedBox(height: 6),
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

            const SizedBox(height: 20),

            CustomGeneralButton(
              text: isTwoFactorAuthenticationEnabled ? "Disable" : "Enable",
              backgroundColor: isTwoFactorAuthenticationEnabled
                  ? AppColors.errorSoft
                  : AppColors.successSoft,
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  context.read<ProfileSettingCubit>().toggleTwoFactorAuth(
                    password: passwordController.text,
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
