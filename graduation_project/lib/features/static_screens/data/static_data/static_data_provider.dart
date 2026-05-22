import 'package:MARN/features/static_screens/data/models/about_marn_model.dart';
import 'package:MARN/features/static_screens/data/models/expansion_model.dart';
import 'package:MARN/features/static_screens/data/models/how_it_works_model.dart';
import 'package:MARN/features/static_screens/data/static_data/about_marn_data_en.dart'
    as about_en;
import 'package:MARN/features/static_screens/data/static_data/about_marn_data_ar.dart'
    as about_ar;
import 'package:MARN/features/static_screens/data/static_data/faq_data_en.dart'
    as faq_en;
import 'package:MARN/features/static_screens/data/static_data/faq_data_ar.dart'
    as faq_ar;
import 'package:MARN/features/static_screens/data/static_data/how_it_works_data_en.dart'
    as how_en;
import 'package:MARN/features/static_screens/data/static_data/how_it_works_data_ar.dart'
    as how_ar;
import 'package:MARN/features/static_screens/data/static_data/privacy_policy_data_en.dart'
    as pp_en;
import 'package:MARN/features/static_screens/data/static_data/privacy_policy_data_ar.dart'
    as pp_ar;
import 'package:MARN/features/static_screens/data/static_data/term_of_use_data_en.dart'
    as tou_en;
import 'package:MARN/features/static_screens/data/static_data/term_of_use_data_ar.dart'
    as tou_ar;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StaticDataProvider {
  static bool isArabic(BuildContext context) =>
      context.locale.languageCode == 'ar';

  static List<ExpansionModel> getForTenants(BuildContext context) {
    return isArabic(context) ? faq_ar.forTenantsAr : faq_en.forTenantsEn;
  }

  static List<ExpansionModel> getForPropertyOwners(BuildContext context) {
    return isArabic(context)
        ? faq_ar.forPropertyOwnersAr
        : faq_en.forPropertyOwners;
  }

  static List<ExpansionModel> getSafetyAndSecurity(BuildContext context) {
    return isArabic(context)
        ? faq_ar.safetyAndSecurityAr
        : faq_en.safetyAndSecurity;
  }

  static List<ExpansionModel> getPaymentsAndBilling(BuildContext context) {
    return isArabic(context)
        ? faq_ar.paymentsAndBillingAr
        : faq_en.paymentsAndBilling;
  }

  static List<ExpansionModel> getPrivacyPolicy(BuildContext context) {
    return isArabic(context)
        ? pp_ar.privacyPolicyDataAr
        : pp_en.privacyPolicyDataEn;
  }

  static List<ExpansionModel> getTermsOfUse(BuildContext context) {
    return isArabic(context)
        ? tou_ar.termsOfUseDataAr
        : tou_en.termsOfUseDataEn;
  }

  static String getPrivacyPolicyLastUpdated(BuildContext context) {
    return isArabic(context)
        ? pp_ar.privacyPolicyLastUpdatedAr
        : pp_en.privacyPolicyLastUpdatedEn;
  }

  static String getTermsOfUseLastUpdated(BuildContext context) {
    return isArabic(context)
        ? tou_ar.termsOfUseLastUpdatedAr
        : tou_en.termsOfUseLastUpdatedEn;
  }

  static AboutMarnData getAboutMarn(BuildContext context) {
    return isArabic(context)
        ? about_ar.aboutMarnDataAr
        : about_en.aboutMarnDataEn;
  }

  static HowItWorksData getHowItWorks(BuildContext context) {
    return isArabic(context)
        ? how_ar.howItWorksDataAr
        : how_en.howItWorksDataEn;
  }
}
