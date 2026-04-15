import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:flutter/material.dart';

class AboutMarnScreen extends StatelessWidget {
  const AboutMarnScreen({super.key});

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
                title: "About MARN",
                subtitle:
                    "Learn more about MARN and our mission to simplify the rental process.",
              ),
              SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  "assets/images/about_marn.jpg",
                  width: MediaQuery.of(context).size.width * 0.9,
                  height: MediaQuery.of(context).size.height * 0.3,
                ),
              ),
              SizedBox(height: 16),
              CustomGeneralContainer(
                child: Column(
                  children: [
                    Text("Our Mission", style: AppTextStyles.headlineLarge),
                    SizedBox(height: 16),
                    Text(
                      "At MARN, we believe everyone deserves a place they can call home. Our mission is to make the rental process enjoyable, efficient, and transparent for both property owners and tenants. Founded in 2026 as a small startup, we've grown to serve thousands across +100 cities, becoming a trusted platform for rental needs.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text("Our Values", style: AppTextStyles.headlineLarge),
              Text(
                "The principles that guide everything we do",
                style: AppTextStyles.bodyMedium,
              ),
              SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildCard(
                    title: "Transparency",
                    description: "Honest communication",
                    icon: Icons.visibility,
                  ),
                  _buildCard(
                    title: "Trust",
                    description: "Building lasting relationships",
                    icon: Icons.favorite,
                  ),
                  _buildCard(
                    title: "Community",
                    description: "Connecting people with places",
                    icon: Icons.people,
                  ),
                  _buildCard(
                    title: "Innovation",
                    description: "Using modern technology",
                    icon: Icons.lightbulb,
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text("Meet Our Team", style: AppTextStyles.headlineLarge),
              Text(
                "Meet the talented individuals behind MARN",
                style: AppTextStyles.bodyMedium,
              ),
              SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildCard(
                    title: "Mobile Developer",
                    description: "Ahmed Makled",
                    icon: Icons.phone_android,
                    height: 200,
                  ),
                  _buildCard(
                    title: "Back-End Developer",
                    description: "- Fares Eldagen \n- Mazen Rabiaa",
                    icon: Icons.storage,
                    height: 200,
                  ),
                  _buildCard(
                    title: "AI Developers",
                    description: "- Abdelrahman Eissa",
                    icon: Icons.smart_toy,
                    height: 200,
                  ),
                  _buildCard(
                    title: "Front-End Developers",
                    description: "- Kaream Foda \n- Mahmoud Elshiha",
                    icon: Icons.code,
                    height: 200,
                  ),
                ],
              ),

              BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String description,
    required IconData icon,
    double? height,
  }) {
    return Container(
      height: height ?? 150,
      width: 150,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.white, size: 40),
          SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelLarge,
          ),
          SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
