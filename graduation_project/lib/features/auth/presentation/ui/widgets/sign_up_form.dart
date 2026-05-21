import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/core/enums/utils/enum_helper.dart';
import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/auth/presentation/state_management/cubit/auth_cubit.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/all_social_button.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/date_picker_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/error_message.dart';
import 'package:MARN/core/widgets/general_box_option.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
  EnumItem? selectedGender;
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
                    context.pop();
                  },
                  child: Text("Sign In", style: AppTextStyles.bodyBold),
                ),
              ],
            ),

            const SizedBox(height: 6),

            /// FIRST NAME
            CustomTextFormField(
              type: CustomTextFormFieldType.name,
              controller: firstNameController,
              labelText: "First Name",
              hintText: "First name",
            ),

            const SizedBox(height: 6),

            /// Last name
            CustomTextFormField(
              type: CustomTextFormFieldType.name,
              controller: lastNameController,
              labelText: "Last Name",
              hintText: "Sir name",
            ),

            const SizedBox(height: 6),

            /// EMAIL
            CustomTextFormField(
              type: CustomTextFormFieldType.email,
              controller: emailController,
              labelText: "Email Address",
              hintText: "you@example.com",
            ),

            const SizedBox(height: 6),

            /// PASSWORD
            CustomTextFormField(
              type: CustomTextFormFieldType.password,
              controller: passwordController,
              labelText: "Password",
              hintText: "Create a password",
              helperText:
                  "Must be at least 8 characters with a mix of letters and numbers",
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

            const SizedBox(height: 6),

            /// GENDER
            Text("Gender", style: AppTextStyles.bodyLarge),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GeneralBoxOption(
                  label: 'Male',
                  icon: Icons.male,
                  isMultiple: true,
                  isSelected:
                      selectedGender?.id ==
                      EnumHelper.findByName(
                        context,
                        EnumType.gender,
                        "Male",
                      )?.id,
                  onTap: () {
                    setState(() {
                      selectedGender = EnumHelper.findByName(
                        context,
                        EnumType.gender,
                        "Male",
                      );
                    });
                  },
                ),
                GeneralBoxOption(
                  label: 'Female',
                  icon: Icons.female,
                  isMultiple: true,
                  isSelected:
                      selectedGender?.id ==
                      EnumHelper.findByName(
                        context,
                        EnumType.gender,
                        "Female",
                      )?.id,
                  onTap: () {
                    setState(() {
                      selectedGender = EnumHelper.findByName(
                        context,
                        EnumType.gender,
                        "Female",
                      );
                    });
                  },
                ),
              ],
            ),
            selectedGender == null
                ? ErrorMessage(message: "Please select the Gender.")
                : const SizedBox(),

            const SizedBox(height: 6),
            DatePickerField(
              labelText: "BirthDate",
              hintText: 'Select your birthdate',
              onDateSelected: (date) {
                setState(() {
                  selectedBirthdate = DateFormat('yyyy-MM-dd').format(date);
                });
              },
            ),
            selectedBirthdate.isEmpty
                ? ErrorMessage(message: "Please select the Birthdate.")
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
                          context.go(AppRoutes.termsOfUseScreen);
                        },
                        child: Text(
                          "Terms of Service",
                          style: AppTextStyles.bodyBold,
                        ),
                      ),
                      Text(" and ", style: AppTextStyles.bodyLarge),
                      GestureDetector(
                        onTap: () {
                          context.go(AppRoutes.privacyPolicyScreen);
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
            !termsAndServices
                ? ErrorMessage(message: "Please accept the terms to continue.")
                : const SizedBox(),
            const SizedBox(height: 6),

            /// SIGN UP BUTTON
            CustomGeneralButton(
              text: "Sign Up",
              onPressed: () {
                if (_formKey.currentState!.validate() &&
                    termsAndServices &&
                    selectedGender != null &&
                    selectedBirthdate != "") {
                  context.read<AuthCubit>().register(
                    firstName: firstNameController.text.trim(),
                    lastName: lastNameController.text.trim(),
                    email: emailController.text.trim(),
                    password: passwordController.text.trim(),
                    confirmPassword: confirmPasswordController.text.trim(),
                    gender: selectedGender!,
                    dateOfBirth: selectedBirthdate,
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
