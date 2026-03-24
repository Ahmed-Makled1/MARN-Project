import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.kTransparent,
      body: SafeArea(
        child: Column(
          children: [
            buildAppBar(context),
            BuildFooter()
          ],
        ),
      ),
    );
  }
}
