import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/custom_divider.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/date_picker_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/gender_option.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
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
            Text(
              "Create Account",
              style: AppStyle.sectionTitle.copyWith(
                fontSize: 28,
                color: AppColor.kPrimaryColor,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Text(
                  "Already have an account? ",
                  style: AppStyle.body.copyWith(color: AppColor.kSecondaryTextColor),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Sign In",
                    style: AppStyle.body.copyWith(
                      color: AppColor.kPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// First name
            Text(
              "First Name",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            CustomTextFormField(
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
            Text(
              "Last Name",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            CustomTextFormField(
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
            Text(
              "Email Address",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),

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
            Text(
              "Password",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),

            const SizedBox(height: 8),

            CustomTextFormField(
              controller: passwordController,
              hintText: "Create a password",
              helper: Text(
                "Must be at least 8 characters with a mix of letters and numbers",
                style: AppStyle.metadata.copyWith(
                  fontSize: 10,
                  color: AppColor.kSecondaryTextColor,
                ),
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

                if (value.length < 6) {
                  return "Password must be at least 6 characters";
                }

                return null;
              },
            ),

            const SizedBox(height: 20),

            /// CONFIRM PASSWORD
            Text(
              "Confirm Password",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),

            const SizedBox(height: 8),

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

            // Gender
            Text(
              "Gender",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),
            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GenderOption(
                  label: 'Male',
                  icon: const Icon(Icons.male),
                  isSelected: selectedGender == 'Male',
                  onTap: () {
                    setState(() {
                      selectedGender = 'Male';
                    });
                  },
                ),
                const SizedBox(width: 16),
                GenderOption(
                  label: 'Female',
                  icon: const Icon(Icons.female),
                  isSelected: selectedGender == 'Female',
                  onTap: () {
                    setState(() {
                      selectedGender = 'Female';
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
                        color: AppColor.kGrayColor,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please select the Gender.",
                        style: AppStyle.metadata.copyWith(
                          color: AppColor.kGrayColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),

            const SizedBox(height: 15),
            Text(
              "BirthDate",
              style: AppStyle.bodyDark.copyWith(color: AppColor.kPrimaryColor),
            ),
            DatePickerField(
              hintText: 'Select your birthdate',
              onDateSelected: (date) {
                setState(() {
                  selectedBirthdate = date.toString();
                });
              },
            ),

            selectedBirthdate == ""
                ? Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColor.kGrayColor,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please select the birthdate.",
                        style: AppStyle.metadata.copyWith(
                          color: AppColor.kGrayColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  )
                : const SizedBox(),

            const SizedBox(height: 20),

            /// Terms and services
            Row(
              children: [
                Checkbox(
                  value: termsAndServices,
                  activeColor: AppColor.kPrimaryColor,
                  onChanged: (value) {
                    setState(() {
                      termsAndServices = value!;
                    });
                  },
                ),
                Expanded(
                  child: Wrap(
                    children: [
                      Text(
                        "I agree to the ",
                        style: AppStyle.body.copyWith(color: AppColor.kSecondaryTextColor),
                      ),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Terms of Service
                        },
                        child: Text(
                          "Terms of Service",
                          style: AppStyle.body.copyWith(
                            color: AppColor.kPrimaryColor,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                      Text(
                        " and ",
                        style: AppStyle.body.copyWith(color: AppColor.kSecondaryTextColor),
                      ),
                      GestureDetector(
                        onTap: () {
                          // افتح صفحة Privacy Policy
                        },
                        child: Text(
                          "Privacy Policy",
                          style: AppStyle.body.copyWith(
                            color: AppColor.kPrimaryColor,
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
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColor.kPrimaryColor,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Please accept the terms to continue.",
                        style: AppStyle.metadata.copyWith(
                          color: AppColor.kPrimaryColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 20),

            /// SIGN UP BUTTON
            CustomGeneralButton(
              text: "Sign Up",
              onPressed: () {
                if (_formKey.currentState!.validate() &&
                    termsAndServices &&
                    selectedGender != "" &&
                    selectedBirthdate != "") {
                  print(firstNameController.text);
                  print(lastNameController.text);
                  print(emailController.text);
                  print(passwordController.text);
                  print(confirmPasswordController.text);
                  print(selectedGender);
                  print(selectedBirthdate);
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
