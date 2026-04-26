import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatefulWidget {
  final String hintText;
  final String? labelText;
  final DateTime? initialValue;
  final void Function(DateTime)? onDateSelected;

  const DatePickerField({
    super.key,
    required this.hintText,
    required this.labelText,
    this.onDateSelected,
    this.initialValue,
  });

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  DateTime? selectedDate;
  String? formattedDate;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null) {
      selectedDate = widget.initialValue;
      formattedDate = DateFormat('dd-MM-yyyy').format(widget.initialValue!);
    }
  }

  @override
  void didUpdateWidget(covariant DatePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialValue != oldWidget.initialValue &&
        widget.initialValue != null) {
      selectedDate = widget.initialValue;
      formattedDate = DateFormat('dd-MM-yyyy').format(widget.initialValue!);
    }
  }

  Future<void> _pickDate() async {
    if (!mounted) return;

    DateTime now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      useRootNavigator: true,
      initialDate: selectedDate ?? DateTime(now.year - 20),
      firstDate: DateTime(now.year - 120),
      lastDate: DateTime(now.year - 13),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        formattedDate = DateFormat('dd-MM-yyyy').format(picked);
      });

      widget.onDateSelected?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null)
          Text(widget.labelText!, style: AppTextStyles.bodyLarge),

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
