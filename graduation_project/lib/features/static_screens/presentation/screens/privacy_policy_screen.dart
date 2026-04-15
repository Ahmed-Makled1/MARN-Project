import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/features/static_screens/data/static_data/privacy_policy_data.dart';
import 'package:MARN/features/static_screens/presentation/widgets/expansion_list_of_item_widget.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildAppBar(context),
              BuildHeader(
                title: "Privacy Policy",
                subtitle: "Your privacy is important to us.",
                date: "Last updated: $privacyPolicyLastUpdated",
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ExpansionListItemWidget(list: privacyPolicyData),
                    SizedBox(height: 16),
                    CustomGeneralContainer(
                      child: Column(
                        children: [
                          CustomIcon(iconData: Icons.question_mark_rounded),
                          BuildHeader(
                            title: "Questions about Privacy Policy?",
                            subtitle:
                                "Contact us for any questions or concerns about our privacy policy",
                          ),
                          SizedBox(height: 20),
                          CustomGeneralButton(
                            text: "Contact Support",
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    BuildFooter(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
