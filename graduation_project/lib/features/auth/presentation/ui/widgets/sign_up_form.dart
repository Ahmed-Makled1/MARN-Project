import 'package:MARN/core/enums/gender.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/auth/data/models/user_model.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/date_picker_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/gender_option.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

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
  String selectedGender = "";
  String selectedBirthdate = "";

  @override
  Widget build(BuildContext context) {
    return CustomGeneralContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text("Create Account", style: AppTextStyles.headlineMedium),

            const SizedBox(height: 6),

            Row(
              children: [
                Text(
                  "Already have an account? ",
                  style: AppTextStyles.bodySmall,
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text("Sign In", style: AppTextStyles.bodyBold),
                ),
              ],
            ),

            const SizedBox(height: 6),

            /// First name
            Text("First Name", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

            CustomTextFormField(
              controller: firstNameController,
              hintText: "First name",
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "First Name is required";
                }
                if (value.length < 2 || value.length > 50) {
                  return "First name must be between 2 and 50 characters.";
                }
                return null;
              },
            ),

            const SizedBox(height: 6),

            /// Last name
            Text("Last Name", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

            CustomTextFormField(
              controller: lastNameController,
              hintText: "Sir name",
              prefixIcon: Icons.person_outline,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Last Name is required";
                }
                if (value.length < 2 || value.length > 50) {
                  return "Last name must be between 2 and 50 characters.";
                }
                return null;
              },
            ),

            const SizedBox(height: 6),

            /// EMAIL
            Text("Email Address", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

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

            const SizedBox(height: 6),

            /// PASSWORD
            Text("Password", style: AppTextStyles.bodyLarge),

            const SizedBox(height: 6),

            CustomTextFormField(
              controller: passwordController,
              hintText: "Create a password",
              helper: Text(
                "Must be at least 8 characters with a mix of letters and numbers",
                style: AppTextStyles.metadata,
              ),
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

            const SizedBox(height: 6),

            // Gender
            Text("Gender", style: AppTextStyles.bodyLarge),
            const SizedBox(height: 6),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GenderOption(
                  label: 'Male',
                  icon: const Icon(Icons.male),
                  isSelected: selectedGender == Gender.male.value,
                  onTap: () {
                    setState(() {
                      selectedGender = Gender.male.value;
                    });
                  },
                ),
                const SizedBox(width: 16),
                GenderOption(
                  label: 'Female',
                  icon: const Icon(Icons.female),
                  isSelected: selectedGender == Gender.female.value,
                  onTap: () {
                    setState(() {
                      selectedGender = Gender.female.value;
                    });
                  },
                ),
              ],
            ),
            selectedGender == ""
                ? Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.error,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please select the Gender.",
                        style: AppTextStyles.metadata,
                      ),
                    ],
                  )
                : const SizedBox(),

            const SizedBox(height: 6),
            Text("BirthDate", style: AppTextStyles.bodyLarge),
            DatePickerField(
              hintText: 'Select your birthdate',
              onDateSelected: (date) {
                setState(() {
                  selectedBirthdate = DateFormat('yyyy-MM-dd').format(date);
                });
              },
            ),

            selectedBirthdate == ""
                ? Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.error,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please select the birthdate.",
                        style: AppTextStyles.metadata,
                      ),
                    ],
                  )
                : const SizedBox(),

            const SizedBox(height: 6),

            /// Terms and services
            Row(
              children: [
                Checkbox(
                  value: termsAndServices,
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    setState(() {
                      termsAndServices = value!;
                    });
                  },
                ),
                Expanded(
                  child: Wrap(
                    children: [
                      Text("I agree to the ", style: AppTextStyles.bodyLarge),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Terms of Service
                        },
                        child: Text(
                          "Terms of Service",
                          style: AppTextStyles.bodyBold,
                        ),
                      ),
                      Text(" and ", style: AppTextStyles.bodyLarge),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Privacy Policy
                        },
                        child: Text(
                          "Privacy Policy",
                          style: AppTextStyles.bodyBold,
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
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.error,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please accept the terms to continue.",
                        style: AppTextStyles.metadata,
                      ),
                    ],
                  ),
            const SizedBox(height: 6),

            /// SIGN UP BUTTON
            CustomGeneralButton(
              text: "Sign Up",
              onPressed: () {
                if (_formKey.currentState!.validate() &&
                    termsAndServices &&
                    selectedGender != "" &&
                    selectedBirthdate != "") {
                  context.read<AuthCubit>().register(
                    UserModel(
                      firstName: firstNameController.text.trim(),
                      lastName: lastNameController.text.trim(),
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                      confirmPassword: confirmPasswordController.text.trim(),
                      gender: selectedGender,
                      dateOfBirth: selectedBirthdate,
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 6),

            /// DIVIDER
            const CustomDivider(text: "Or continue with"),

            const SizedBox(height: 6),

            /// SOCIAL BUTTONS
            const AllSocialButtons(),
          ],
        ),
      ),
    );
  }
}
