import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AppColors.transparent,
      appBar: AppBar(
        title: buildAppBar(context),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.transparent,
      ),
      body: SafeArea(
        child: ListView(
          children: [
            Text("Settings", style: AppTextStyles.headlineMedium),
            Text("Account", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Edit Profile"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text("Change Password"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),
            Text("Preferences", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.person_2),
              title: const Text("Roommate Preferences & Lifestyle"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),
            Text("Notifications", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text("Notifications"),
              trailing: Switch(value: false, onChanged: (value) {}),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),
            Text("Appearance", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text("Theme"),
              trailing: Switch(value: false, onChanged: (value) {}),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),

            Text("Security", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text("Two-Factor Authentication"),
              trailing: Switch(value: false, onChanged: (value) {}),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text("Identity Verification"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Scaffold()),
                );
              },
            ),

            const Divider(),
            Text("About", style: AppTextStyles.headlineSmall),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About MARN"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.aboutMarnScreen);
              },
            ),
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text("How it Works"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.howItWorksScreen);
              },
            ),
            ListTile(
              leading: const Icon(Icons.question_answer),
              title: const Text("FAQ"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.faqScreen);
              },
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip),
              title: const Text("Privacy Policy"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.privacyPolicyScreen);
              },
            ),
            ListTile(
              leading: const Icon(Icons.description),
              title: const Text("Terms of Use"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.termsOfUseScreen);
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text("Contact"),
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.contactScreen);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
