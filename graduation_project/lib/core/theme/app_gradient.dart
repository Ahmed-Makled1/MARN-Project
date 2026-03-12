import 'package:flutter/material.dart';
import 'app_color.dart';

abstract class AppGradient {
  /// Primary Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColor.kPrimaryColor, AppColor.kPrimarySoftColor],
  );

  /// Primary Light Gradient
  static const LinearGradient primaryLightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColor.kPrimaryColor, AppColor.kPrimaryLightColor],
  );

  /// Background Gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      AppColor.kBackgroundColor,
      AppColor.kWhite,
      AppColor.kBackgroundColor,
    ],
    stops: [0.0, 0.5, 1.0],
  );

  /// Logo Gradient
  static const LinearGradient logoGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColor.kLogoDarker, AppColor.kLogoLighter],
  );
}
