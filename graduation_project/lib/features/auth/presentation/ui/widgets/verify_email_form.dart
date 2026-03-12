import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/otp_fields.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/otp_timer.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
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
    return CustomGeneralContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CustomIcon(iconData: Icons.mail_outline),
          const SizedBox(height: 24),

          /// Title
          Text(
            "Verify Your Email",
            style: AppStyle.sectionTitle.copyWith(
              color: AppColor.kPrimaryColor,
              fontSize: 26,
            ),
          ),

          const SizedBox(height: 8),

          /// Subtitle
          Text(
            "OTP sent to your email",
            style: AppStyle.body.copyWith(
              color: AppColor.kSecondaryTextColor,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            widget.email,
            style: AppStyle.body.copyWith(
              color: AppColor.kPrimaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 28),

          /// Instruction
          Text(
            "Enter 6-digit code",
            style: AppStyle.bodyDark.copyWith(
              color: AppColor.kPrimaryColor,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 16),

          /// OTP Fields
          const OtpFields(),
          const SizedBox(height: 20),

          /// Resend timer
          const OtpTimer(),

          const SizedBox(height: 28),

          /// Button
          CustomGeneralButton(text: "Verify & Continue", onPressed: () {}),

          const SizedBox(height: 24),

          /// Footer
          Wrap(
            direction: Axis.horizontal,
            alignment: WrapAlignment.center,
            children: [
              Text(
                "Didn't receive the code? ",
                style: AppStyle.body.copyWith(
                  color: AppColor.kSecondaryTextColor,
                ),
              ),
              InkWell(
                onTap: () {},
                child: Text(
                  "Contact support",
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
    );
  }
}
