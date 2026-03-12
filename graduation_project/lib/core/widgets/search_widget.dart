import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';

class SearchWidget extends StatelessWidget {
  final String hintText;
  final VoidCallback onPressed;
  final TextEditingController controller;
  const SearchWidget({
    super.key,
    required this.hintText,
    required this.onPressed,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColor.kWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.kBlack.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        onSubmitted: (value) {
          onPressed();
        },
        controller: controller,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppStyle.body.copyWith(color: AppColor.kGrayColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          prefixIcon: IconButton(
            icon: const Icon(Icons.search),
            color: AppColor.kSecondaryTextColor,
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}
