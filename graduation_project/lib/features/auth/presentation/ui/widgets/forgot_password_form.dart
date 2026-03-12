import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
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
    return CustomGeneralContainer(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text(
              "Reset Password",
              style: AppStyle.sectionTitle.copyWith(
                fontSize: 28,
                color: AppColor.kPrimaryColor,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Enter your email to receive reset instructions",
              style: AppStyle.body.copyWith(
                color: AppColor.kSecondaryTextColor,
              ),
            ),

            const SizedBox(height: 30),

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

            /// SIGN IN BUTTON
            CustomGeneralButton(
              text: "Send Rest Link",
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  print(emailController.text);
                }
              },
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: ShapeDecoration(
                color: AppColor.kPrimarySoftColor,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(
                    width: 1.6,
                    color: AppColor.kPrimarySoftColor,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "● Reset link valid for 24 hours",
                    style: AppStyle.bodyDark.copyWith(
                      color: AppColor.kPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "● Secure password recovery",
                    style: AppStyle.bodyDark.copyWith(
                      color: AppColor.kPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "● Access restored in minutes",
                    style: AppStyle.bodyDark.copyWith(
                      color: AppColor.kPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  "Remember your password? ",
                  style: AppStyle.body.copyWith(
                    color: AppColor.kSecondaryTextColor,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    " Sign in",
                    style: AppStyle.body.copyWith(
                      color: AppColor.kPrimaryColor,
                      fontWeight: FontWeight.bold,
                    ),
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
