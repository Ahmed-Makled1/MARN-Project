import 'package:MARN/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_color.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final Widget? helper;
  final IconData prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.helper,
    this.suffixIcon,
    this.validator,
    this.obscureText = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppStyle.bodyDark,
        helper: helper,
        prefixIcon: Icon(prefixIcon, color: AppColor.kBorderColor),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppColor.kPrimarySoftColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: AppColor.kBorderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: AppColor.kBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: AppColor.kBorderColor),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
