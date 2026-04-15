import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Error404Screen extends StatelessWidget {
  const Error404Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildAppBar(context),
              SizedBox(height: MediaQuery.of(context).size.height * 0.25),
              CustomGeneralContainer(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("404", style: AppTextStyles.headlineLarge),
                    Text("Page Not Found", style: AppTextStyles.headlineSmall),
                    SizedBox(height: 16),
                    Text(
                      "The page you are looking for does not exist or has been moved.",
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium,
                    ),
                    SizedBox(height: 16),
                    CustomGeneralButton(
                      text: "Back to Home",
                      onPressed: () {
                        context.go(AppRoutes.splashScreen);
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.20),
              BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
