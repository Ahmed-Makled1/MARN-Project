import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class GeneralBoxOption extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool isSelected;
  final bool isMultiple;
  final IconData icon;

  const GeneralBoxOption({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    this.isMultiple = false,
    required this.onTap,
  });

  @override
  State<GeneralBoxOption> createState() => _GeneralBoxOptionState();
}

class _GeneralBoxOptionState extends State<GeneralBoxOption> {
  late bool isSelected;

  @override
  void initState() {
    super.initState();
    isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!widget.isMultiple) {
          setState(() {
            isSelected = !isSelected;
          });
        }
        widget.onTap();
      },
      child: Container(
        height: 110,
        width: 135,
        constraints: const BoxConstraints(maxHeight: 135),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: ShapeDecoration(
          color: !widget.isMultiple
              ? (isSelected ? AppColors.primarySoft : AppColors.surfaceVariant)
              : (widget.isSelected
                    ? AppColors.primarySoft
                    : AppColors.surfaceVariant),
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1.6,
              color: !widget.isMultiple
                  ? (isSelected ? AppColors.primary : AppColors.transparent)
                  : (widget.isSelected
                        ? AppColors.primary
                        : AppColors.transparent),
            ),
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(widget.icon),
            const SizedBox(height: 10),
            Text(
              widget.label,
              style: AppTextStyles.bodyBold,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
