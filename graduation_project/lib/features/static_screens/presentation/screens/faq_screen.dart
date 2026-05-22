import 'package:MARN/core/localization/locale_keys.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_icon.dart';
import 'package:MARN/core/widgets/search_widget.dart';
import 'package:MARN/features/static_screens/data/static_data/static_data_provider.dart';
import 'package:MARN/features/static_screens/presentation/manager/faq_search_controller.dart';
import 'package:MARN/features/static_screens/presentation/widgets/expansion_list_of_item_widget.dart';
import 'package:MARN/features/static_screens/presentation/widgets/head_line_widget.dart';
import 'package:easy_localization/easy_localization.dart';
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
        ...StaticDataProvider.getForTenants(context),
        ...StaticDataProvider.getForPropertyOwners(context),
        ...StaticDataProvider.getSafetyAndSecurity(context),
        ...StaticDataProvider.getPaymentsAndBilling(context),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final tenantsList = StaticDataProvider.getForTenants(context);
    final ownersList = StaticDataProvider.getForPropertyOwners(context);
    final safetyList = StaticDataProvider.getSafetyAndSecurity(context);
    final paymentsList = StaticDataProvider.getPaymentsAndBilling(context);

    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: scrollController,
          child: Column(
            children: [
              buildAppBar(context),
              BuildHeader(
                title: LocaleKeys.staticScreensTitlesFaq.tr(),
                subtitle: LocaleKeys.staticScreensSubtitlesFaq.tr(),
              ),
              SearchWidget(
                hintText: LocaleKeys.staticScreensPlaceholdersSearchFaq.tr(),
                onPressed: searchFAQ,
                controller: searchController,
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    HeadLineWidget(title: LocaleKeys.staticScreensTitlesFaqForTenants.tr()),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: tenantsList,
                    ),
                    HeadLineWidget(title: LocaleKeys.staticScreensTitlesFaqForPropertyOwners.tr()),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: ownersList,
                    ),
                    HeadLineWidget(title: LocaleKeys.staticScreensTitlesFaqSafetyAndSecurity.tr()),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: safetyList,
                    ),
                    HeadLineWidget(title: LocaleKeys.staticScreensTitlesFaqPaymentsAndBilling.tr()),
                    ExpansionListItemWidget(
                      itemKeys: itemKeys,
                      list: paymentsList,
                    ),
                    const SizedBox(height: 16),
                    CustomGeneralContainer(
                      child: Column(
                        children: [
                          const CustomIcon(iconData: Icons.question_mark_rounded),
                          BuildHeader(
                            title: LocaleKeys.staticScreensTitlesStillHaveQuestions.tr(),
                            subtitle:
                                LocaleKeys.staticScreensSubtitlesStillHaveQuestions.tr(),
                          ),
                          const SizedBox(height: 20),
                          CustomGeneralButton(
                            text: LocaleKeys.staticScreensButtonsContactSupport.tr(),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    const BuildFooter(),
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
