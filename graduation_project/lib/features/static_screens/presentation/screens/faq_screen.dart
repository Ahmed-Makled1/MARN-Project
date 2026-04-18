import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/static_screens/data/static_data/faq_data.dart';
import 'package:MARN/features/static_screens/presentation/manager/faq_search_controller.dart';
import 'package:MARN/features/static_screens/presentation/widgets/expansion_list_of_item_widget.dart';
import 'package:MARN/features/static_screens/presentation/widgets/head_line_widget.dart';
import 'package:flutter/material.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});
  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final Map<String, GlobalKey> itemKeys = {};
  void searchFAQ(String value) {
    FAQSearchController.searchFAQ(
      query: value.trim(),
      itemKeys: itemKeys,
      allItems: [
        ...forTenants,
        ...forPropertyOwners,
        ...safetyAndSecurity,
        ...paymentsAndBilling,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: scrollController,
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
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: forTenants,
                    ),
                    HeadLineWidget(title: "For Property Owners"),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: forPropertyOwners,
                    ),
                    HeadLineWidget(title: "Safety & Security"),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: safetyAndSecurity,
                    ),
                    HeadLineWidget(title: "Payments & Billing"),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: paymentsAndBilling,
                    ),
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
