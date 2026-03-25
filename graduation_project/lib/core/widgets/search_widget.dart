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
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColor.kPrimarySoftColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColor.kBlack.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, value, child) {
          return TextField(
            controller: controller,
            onSubmitted: (_) => onPressed(),
            style: AppStyle.bodyDark,
            cursorColor: AppColor.kPrimaryColor,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: AppStyle.bodyHint,
              border: InputBorder.none,

              prefixIcon: Icon(Icons.search, color: AppColor.kPrimaryColor),

              suffixIcon: value.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        controller.clear();
                        onPressed();
                      },
                    )
                  : null,

              contentPadding: const EdgeInsets.symmetric(
                vertical: 14,
                horizontal: 10,
              ),
            ),
          );
        },
      ),
    );
  }
}
