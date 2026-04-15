import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/features/static_screens/presentation/widgets/build_static_card.dart';
import 'package:flutter/material.dart';

class HowItWorksScreen extends StatelessWidget {
  const HowItWorksScreen({super.key});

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
                title: "How MARN works",
                subtitle:
                    "Your complete guide to finding the perfect rental or listing your property",
              ),
              SizedBox(height: 16),
              CustomDivider(text: "For Tenants"),
              SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  BuildStaticCard(
                    title: "Search & Filter",
                    description:
                        "thousands of listings with fitters for location, price, and roommate preferences,",
                    icon: Icons.search,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Schedule Tours",
                    description:
                        "Book virtual or in-person tours at your convenience. View photos and 3D walkthroughs.",
                    icon: Icons.calendar_today,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Connect & Chat",
                    description:
                        "Message property owners and potential roommates directly. Get answers to all your questions instantly.",
                    icon: Icons.chat_bubble,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Book & Move In",
                    description:
                        "Complete your application online, sign the lease digitally, and pay securely. Move into your new home!",
                    icon: Icons.move_to_inbox,
                    height: 230,
                  ),
                ],
              ),
              SizedBox(height: 16),
              CustomDivider(text: "For Property Owners"),
              SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  BuildStaticCard(
                    title: "List Your Property",
                    description:
                        "Create a detailed listing with photos, descriptions, and amenities. Set your price",
                    icon: Icons.home,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Screen Tenants",
                    description:
                        "Review verified tenant profiles, background checks, and references. Choose the best match for your property.",
                    icon: Icons.person_search,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Communicate",
                    description:
                        "Chat with interested tenants, schedule tours, and answer questions through our secure messaging platform.",
                    icon: Icons.chat_bubble,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Manage & Earn",
                    description:
                        "Accept payments, handle maintenance requests, and track your earnings all from one dashboard.",
                    icon: Icons.attach_money,
                    height: 230,
                  ),
                ],
              ),
              SizedBox(height: 16),
              CustomDivider(text: "Why Choose MARN?"),
              SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  BuildStaticCard(
                    title: "Verified Listings",
                    description:
                        "All properties are verified for authenticity and accuracy.",
                    icon: Icons.verified_user,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Secure Payments",
                    description:
                        "End-to-end encrypted payment processing for your safety.",
                    icon: Icons.payment,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Compatibility Matching",
                    description:
                        "Smart algorithm matches you with compatible roommates.",
                    icon: Icons.group,
                    height: 230,
                  ),
                  BuildStaticCard(
                    title: "Market Insights",
                    description:
                        "Access real-time market data and pricing analytics.",
                    icon: Icons.analytics,
                    height: 230,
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
}
