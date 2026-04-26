import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatefulWidget {
  final String hintText;
  final String? labelText;
  final void Function(DateTime)? onDateSelected;

  const DatePickerField({
    super.key,
    required this.hintText,
    required this.labelText,
    this.onDateSelected,
  });

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  DateTime? selectedDate;
  String? formattedDate;
  Future<void> _pickDate() async {
    if (!mounted) return;

    DateTime now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      useRootNavigator: true,
      initialDate: DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(now.year - 120, now.month, now.day),
      lastDate: DateTime(now.year - 13, now.month, now.day),
    );

    if (picked != null) {
      formattedDate = DateFormat('yyyy-MM-dd').format(picked);
      setState(() {
        selectedDate = picked;
      });
      widget.onDateSelected?.call(picked);
    }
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
        InkWell(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, color: AppColors.border),
                const SizedBox(width: 12),
                Expanded(
                  child: formattedDate != null
                      ? Text(formattedDate!, style: AppTextStyles.bodyLarge)
                      : Text(widget.hintText, style: AppTextStyles.bodyHint),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
