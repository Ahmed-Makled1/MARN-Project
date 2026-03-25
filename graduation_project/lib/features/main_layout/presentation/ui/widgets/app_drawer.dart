import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: AppColors.primary),
            accountName: Text(
              "Ahmed Makled",
              style: AppTextStyles.headlineSmall,
            ),
            accountEmail: Text(
              "ahmed@gmail.com",
              style: AppTextStyles.bodyMedium,
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: AppColors.primarySoft,
              child: Icon(Icons.person, color: AppColors.primary, size: 40),
            ),
          ),

          // Items
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Scaffold()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Scaffold()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Scaffold()),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About MARN"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.aboutMarnScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text("How it Works"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.howItWorksScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: const Text("Pricing"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.pricingScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.question_answer),
            title: const Text("FAQ"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.faqScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text("Privacy Policy"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.privacyPolicyScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text("Terms of Use"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.termsOfUseScreen);
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail),
            title: const Text("Contact"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.contactScreen);
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
