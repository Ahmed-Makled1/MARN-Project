import 'package:flutter/material.dart';
import 'app_color.dart';

abstract class AppStyle {
  /// =========================
  /// Section Titles
  /// =========================
  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColor.kPrimaryTextColor,
  );

  static const TextStyle sectionSubtitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.2,
    color: AppColor.kSecondaryTextColor,
  );

  /// =========================
  /// Card Titles
  /// =========================
  static const TextStyle cardTitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 28 / 18,
    color: AppColor.kPrimaryTextColor,
  );

  /// =========================
  /// Price
  /// =========================
  static const TextStyle price = TextStyle(
    fontFamily: 'Inter',
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    color: AppColor.kPrimaryColor,
  );

  static const TextStyle priceUnit = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColor.kMutedTextColor,
  );

  /// =========================
  /// Feature Titles
  /// =========================
  static const TextStyle featureTitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    color: AppColor.kPrimaryTextColor,
  );

  /// =========================
  /// Chat
  /// =========================
  static const TextStyle chatUserName = TextStyle(
    fontFamily: 'Inter',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 28 / 18,
    color: AppColor.kPrimaryTextColor,
  );

  static const TextStyle chatUserSubtitle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColor.kSecondaryTextColor,
  );

  static const TextStyle chatMessage = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColor.kPrimaryTextColor,
  );

  static const TextStyle chatMessageTime = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    color: AppColor.kSecondaryTextColor,
  );

  /// =========================
  /// Descriptions
  /// =========================
  static const TextStyle body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColor.kSecondaryTextColor,
  );

  static const TextStyle bodyHint = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: Colors.grey,
  );

  static const TextStyle bodyDark = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 24 / 16,
    color: AppColor.kPrimaryTextColor,
  );

  /// =========================
  /// Small Text
  /// =========================
  static const TextStyle metadata = TextStyle(
    fontFamily: 'Inter',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
    color: AppColor.kSecondaryTextColor,
  );

  static const TextStyle rating = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    color: AppColor.kPrimaryTextColor,
  );

  /// =========================
  /// Buttons
  /// =========================
  static const TextStyle button = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    color: AppColor.kWhite,
  );

  /// =========================
  /// Logo Text
  /// =========================
  //logo text in splash screen
  static const TextStyle logoMark = TextStyle(
    color: AppColor.kWhite,
    fontSize: 64,
    fontFamily: 'Segoe UI Emoji',
    fontWeight: FontWeight.w700,
  );

  static const TextStyle logoText = TextStyle(
    color: AppColor.kLogoText,
    fontSize: 48,
    fontFamily: 'Segoe UI Emoji',
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
  );

  static const TextStyle logoSubtitle = TextStyle(
    color: AppColor.kPrimaryTextColor,
    fontSize: 16,
    fontFamily: 'Segoe UI Emoji',
    fontWeight: FontWeight.w500,
  );

  // logo text in appbar
  static const TextStyle logoMarkSmall = TextStyle(
    color: AppColor.kWhite,
    fontSize: 24,
    fontFamily: 'Segoe UI Emoji',
    fontWeight: FontWeight.w700,
    height: 1.50,
  );

  static const TextStyle logoTextSmall = TextStyle(
    color: AppColor.kLogoText,
    fontSize: 32,
    fontFamily: 'Segoe UI Emoji',
    fontWeight: FontWeight.w700,
    height: 1.50,
  );
}
