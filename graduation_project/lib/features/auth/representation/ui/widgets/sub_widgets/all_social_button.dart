import 'package:MARN/features/auth/representation/ui/widgets/sub_widgets/social_button.dart';
import 'package:flutter/material.dart';

class AllSocialButtons extends StatelessWidget {
  const AllSocialButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SocialButton(
          icon: Icons.g_mobiledata,
          text: "Google",
          onPressed: () {},
        ),

        const SizedBox(width: 12),

        SocialButton(icon: Icons.facebook, text: "Facebook", onPressed: () {}),
      ],
    );
  }
}
