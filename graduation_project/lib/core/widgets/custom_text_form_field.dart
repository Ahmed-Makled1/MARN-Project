import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_colors.dart';

enum CustomTextFormFieldType { email, name, password, text, phone }

class CustomTextFormField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? prefixIcon;
  final String? labelText;
  final String? helperText;
  final CustomTextFormFieldType type;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final int? maxLines;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
    required this.type,
    this.helperText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.maxLines,
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool obscureText;

  @override
  void initState() {
    obscureText = widget.type == CustomTextFormFieldType.password
        ? true
        : false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.labelText != null
            ? Text(widget.labelText!, style: AppTextStyles.bodyLarge)
            : const SizedBox(),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          keyboardType: switch (widget.type) {
            CustomTextFormFieldType.email => TextInputType.emailAddress,
            CustomTextFormFieldType.name => TextInputType.text,
            CustomTextFormFieldType.password => TextInputType.visiblePassword,
            CustomTextFormFieldType.text => TextInputType.text,
            CustomTextFormFieldType.phone => TextInputType.phone,
          },
          obscureText: obscureText,
          onTapOutside: (event) {
            FocusScope.of(context).unfocus();
          },
          maxLines: widget.maxLines ?? 1,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: AppTextStyles.bodyHint,
            helper: widget.helperText != null
                ? Text(widget.helperText!, style: AppTextStyles.metadata)
                : null,
            prefixIcon: switch (widget.type) {
              CustomTextFormFieldType.email => Icon(
                Icons.email_outlined,
                color: AppColors.border,
              ),
              CustomTextFormFieldType.name => Icon(
                Icons.person_outline,
                color: AppColors.border,
              ),
              CustomTextFormFieldType.password => Icon(
                Icons.lock_outline,
                color: AppColors.border,
              ),
              CustomTextFormFieldType.text => null,
              CustomTextFormFieldType.phone => Icon(
                Icons.phone,
                color: AppColors.border,
              ),
            },
            suffixIcon: widget.type == CustomTextFormFieldType.password
                ? IconButton(
                    icon: Icon(
                      obscureText ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        obscureText = !obscureText;
                      });
                    },
                  )
                : widget.suffixIcon,
            filled: true,
            fillColor: AppColors.surfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: const BorderSide(color: AppColors.primary),
            ),
          ),
          validator: switch (widget.type) {
            CustomTextFormFieldType.email =>
              widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return "Email is required";
                    }
                    if (!RegExp(
                      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                    ).hasMatch(value)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
            CustomTextFormFieldType.name =>
              widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return "${widget.labelText} is required";
                    }
                    if (value.length < 2 || value.length > 50) {
                      return "${widget.labelText} must be between 2 and 50 characters.";
                    }
                    return null;
                  },
            CustomTextFormFieldType.password =>
              widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    }
                    if (!value.contains(RegExp(r"[A-Z]"))) {
                      return "Password Must Contains at least one Upper Case";
                    }

                    if (!value.contains(RegExp(r"[a-z]"))) {
                      return "Password Must Contains at least one Lower Case";
                    }

                    if (!value.contains(RegExp(r"[0-9]"))) {
                      return "Password Must Contains at least one Number";
                    }

                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                    return null;
                  },
            CustomTextFormFieldType.text =>
              widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return "${widget.labelText} is required";
                    }
                    return null;
                  },
            CustomTextFormFieldType.phone =>
              widget.validator ??
                  (value) {
                    if (value == null || value.isEmpty) {
                      return "${widget.labelText} is required";
                    }
                    if (!RegExp(r"^[0-9]{11}$^").hasMatch(value)) {
                      return "Enter a valid phone number";
                    }
                    return null;
                  },
          },
          onChanged: widget.onChanged,
        ),
      ],
    );
  }
}
