import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/static_screens/data/static_data/faq_data.dart';
import 'package:MARN/features/static_screens/representation/widgets/expansion_list_of_item_widget.dart';
import 'package:MARN/features/static_screens/representation/widgets/head_line_widget.dart';
import 'package:flutter/material.dart';

class FAQScreen extends StatelessWidget {
  FAQScreen({super.key});
  final TextEditingController searchController = TextEditingController();
  void searchFAQ() {
    print("Search FAQ");
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SingleChildScrollView(
          child: Column(
            children: [
              buildAppBar(context),
              BuildHeader(
                title: "Frequently Asked Questions",
                subtitle: "Find answers to common questions about using MARN",
              ),
              SearchWidget(
                hintText: "Search FAQ",
                onPressed: searchFAQ,
                controller: searchController,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    HeadLineWidget(title: "For Tenants"),
                    ExpansionListItemWidget(list: forTenants),
                    HeadLineWidget(title: "For Property Owners"),
                    ExpansionListItemWidget(list: forPropertyOwners),
                    HeadLineWidget(title: "Safety & Security"),
                    ExpansionListItemWidget(list: safetyAndSecurity),
                    HeadLineWidget(title: "Payments & Billing"),
                    ExpansionListItemWidget(list: paymentsAndBilling),
                    SizedBox(height: 16),
                    CustomGeneralContainer(
                      child: Column(
                        children: [
                          CustomIcon(iconData: Icons.question_mark_rounded),
                          BuildHeader(
                            title: "Still Have Questions?",
                            subtitle:
                                "Our support team is here to help you out",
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
