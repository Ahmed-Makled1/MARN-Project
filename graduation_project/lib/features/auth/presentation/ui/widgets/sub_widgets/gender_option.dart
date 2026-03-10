import 'package:MARN/core/utilities/app_color.dart';
import 'package:flutter/material.dart';

class GenderOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Icon icon;

  const GenderOption({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 100,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: ShapeDecoration(
            color: AppColors.kAccentOverlay19,
            shape: RoundedRectangleBorder(
              side: BorderSide(
                width: 1.6,
                color: isSelected
                    ? AppColors.kAccentColor
                    : AppColors.kAccentOverlay19,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              icon,
              SizedBox(height: 10),
              Text(label, style: TextStyle(color: AppColors.kPrimaryColor)),
            ],
          ),
        ),
      ),
    );
  }
}
