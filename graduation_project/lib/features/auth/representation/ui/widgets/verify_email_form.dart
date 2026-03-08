import 'package:MARN/core/utilities/app_color.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/form_container.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/otp_fields.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/otp_timer.dart';
import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/primary_button.dart';
import 'package:flutter/material.dart';

class VerifyEmailForm extends StatefulWidget {
  final String email;
  const VerifyEmailForm({super.key, required this.email});

  @override
  State<VerifyEmailForm> createState() => _VerifyEmailFormState();
}

class _VerifyEmailFormState extends State<VerifyEmailForm> {
  @override
  Widget build(BuildContext context) {
    return FormContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// Icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.kAccentColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.mail_outline,
              color: Colors.white,
              size: 36,
            ),
          ),

          const SizedBox(height: 24),

          /// Title
          Text(
            "Verify Your Email",
            style: TextStyle(
              color: AppColors.kPrimaryColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          /// Subtitle
          Text(
            "OTP sent to your email",
            style: TextStyle(color: AppColors.kSecondaryColor, fontSize: 14),
          ),

          const SizedBox(height: 4),

          Text(
            widget.email,
            style: TextStyle(
              color: AppColors.kAccentColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 28),

          /// Instruction
          Text(
            "Enter 6-digit code",
            style: TextStyle(color: AppColors.kPrimaryColor, fontSize: 14),
          ),

          const SizedBox(height: 16),

          /// OTP Fields
          const OtpFields(),
          const SizedBox(height: 20),

          /// Resend timer
          OtpTimer(),

          const SizedBox(height: 28),

          /// Button
          PrimaryButton(text: "Verify & Continue", onPressed: () {}),

          const SizedBox(height: 24),

          /// Footer
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Didn't receive the code? ",
                style: TextStyle(color: AppColors.kSecondaryColor),
              ),
              InkWell(
                onTap: () {},
                child: Text(
                  "Contact support",
                  style: TextStyle(color: AppColors.kAccentColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
