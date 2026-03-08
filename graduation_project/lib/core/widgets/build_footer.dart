import 'package:flutter/material.dart';
import 'package:MARN/core/utilities/app_color.dart';

class BuildFooter extends StatelessWidget {
  const BuildFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 24,
        horizontal: 20,
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          /// COPYRIGHT
          const Text(
            '© 2026 MARN. All rights reserved.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.kSecondaryColor,
              fontSize: 12,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 12),

          /// LINKS
          Wrap(
            alignment: WrapAlignment.center,
            spacing: width < 400 ? 12 : 24,
            children: [

              _FooterLink(
                title: "Privacy",
                onTap: () {},
              ),

              _FooterLink(
                title: "Terms",
                onTap: () {},
              ),

              _FooterLink(
                title: "Contact",
                onTap: () {},
              ),

            ],
          )
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {

  final String title;
  final VoidCallback onTap;

  const _FooterLink({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: onTap,

      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.kSecondaryColor,
          fontSize: 12,
          height: 1.5,
        ),
      ),
    );
  }
}