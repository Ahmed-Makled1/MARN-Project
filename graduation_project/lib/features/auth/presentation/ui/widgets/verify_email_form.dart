import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/otp_fields.dart';
import 'package:MARN/features/auth/presentation/ui/widgets/sub_widgets/otp_timer.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
          Text("Verify Your Email", style: AppTextStyles.headlineMedium),

          const SizedBox(height: 8),

          /// Subtitle
          Text("OTP sent to your email", style: AppTextStyles.bodySmall),

          const SizedBox(height: 4),

          Text(widget.email, style: AppTextStyles.bodyMedium),

          const SizedBox(height: 28),

          /// Instruction
          Text("Enter 6-digit code", style: AppTextStyles.bodyBold),

          const SizedBox(height: 16),

          /// OTP Fields
          const OtpFields(),
          const SizedBox(height: 20),

          /// Resend timer
          const OtpTimer(),

          const SizedBox(height: 28),

          /// Button
          CustomGeneralButton(
            text: "Verify & Continue",
            onPressed: () {
              context.push(AppRoutes.mainLayoutScreen);
            },
          ),

          const SizedBox(height: 24),

          /// Footer
          Wrap(
            direction: Axis.horizontal,
            alignment: WrapAlignment.center,
            children: [
              Text("Didn't receive the code? ", style: AppTextStyles.bodyLarge),
              InkWell(
                onTap: () {},
                child: Text("Contact support", style: AppTextStyles.bodyBold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
