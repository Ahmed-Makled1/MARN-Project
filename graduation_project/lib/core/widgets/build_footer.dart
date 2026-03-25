import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class BuildFooter extends StatelessWidget {
  const BuildFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// COPYRIGHT
          Text(
            '© 2026 MARN. All rights reserved.',
            textAlign: TextAlign.center,
            style: AppTextStyles.metadata,
          ),

          const SizedBox(height: 12),

          /// LINKS
          Wrap(
            alignment: WrapAlignment.center,
            spacing: width < 400 ? 12 : 24,
            children: [
              _FooterLink(title: "About MARN", route: AppRoutes.aboutMarnScreen),
              _FooterLink(title: "How it Works", route: AppRoutes.howItWorksScreen),
              _FooterLink(title: "Pricing", route: AppRoutes.pricingScreen),
              _FooterLink(title: "FAQ", route: AppRoutes.faqScreen),
              _FooterLink(title: "Privacy Policy", route: AppRoutes.privacyPolicyScreen),
              _FooterLink(title: "Terms of Use", route: AppRoutes.termsOfUseScreen),
              _FooterLink(title: "Contact", route: AppRoutes.contactScreen),
            ],
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String title;
  final String route;

  const _FooterLink({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushNamed(context, route);
        }
      },
      child: Text(title, style: AppTextStyles.metadata),
    );
  }
}
