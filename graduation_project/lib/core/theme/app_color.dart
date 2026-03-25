import 'package:flutter/material.dart';

abstract class AppColor {
  // Primary Colors
  static const Color kPrimaryColor = Color(0xFF3A6EA5);
  static const Color kPrimarySoftColor = Color.fromARGB(255, 201, 218, 235);
  static const Color kPrimaryLightColor = Color(0xFF9CBBDC);
  static const Color kPrimaryDarkColor = Color(0xFF2E5A8A);

  // Background Colors
  static const Color kBackgroundColor = Color(0xFFF2F4F6);
  static const Color kSoftBackgroundColor = Color(0xFFFFFBE9);
  static const Color kCardColor = Color(0xFFFFFFFF);

  // Text Colors
  static const Color kPrimaryTextColor = Color.fromARGB(255, 48, 92, 138);
  static const Color kSecondaryTextColor = Color(0xFF4A5565);
  static const Color kMutedTextColor = Color(0xFF6A7282);

  // Neutral / Gray
  static const Color kBorderColor = Color(0xFF3A6EA5);
  static const Color kGrayColor = Color(0xFF99A1AF);
  static const Color kGrayLightColor = Color(0xFFE8E8E8);
  static const Color kDarkGrayColor = Color(0xFF364153);
  static const Color kSurfaceDarkColor = Color(0xFF2A2A2A);

  // Logo colors
  static const Color kLogoDarker = Color(0xFF2E5A8A);
  static const Color kLogoLighter = Color(0xFF3A6EA5);
  static const Color kLogoText = Color(0xFF9CBBDC);

  // Basic Colors
  static const Color kBlack = Color(0xFF000000);
  static const Color kWhite = Color(0xFFFFFFFF);
  static const Color kWhite90 = Color(0xE6FFFFFF);
  static const Color kTransparent = Colors.transparent;
}
