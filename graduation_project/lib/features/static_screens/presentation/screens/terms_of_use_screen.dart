import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/features/static_screens/data/static_data/term_of_use_data.dart';
import 'package:MARN/features/static_screens/presentation/widgets/expansion_list_of_item_widget.dart';
import 'package:flutter/material.dart';

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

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
                title: "Terms of Use",
                subtitle: "Please read these terms carefully.",
                date: "Last updated: $termsOfUseLastUpdated",
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ExpansionListItemWidget(list: termsOfUseData),
                    SizedBox(height: 16),
                    CustomGeneralContainer(
                      child: Column(
                        children: [
                          CustomIcon(iconData: Icons.question_mark_rounded),
                          BuildHeader(
                            title: "Questions about Terms of Use?",
                            subtitle:
                                "Contact us for any questions or concerns about our terms of use",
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
