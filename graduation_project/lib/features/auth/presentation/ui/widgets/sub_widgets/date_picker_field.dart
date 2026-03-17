import 'package:flutter/material.dart';
import 'package:MARN/core/theme/app_color.dart';
import 'package:MARN/core/theme/app_style.dart';
import 'package:intl/intl.dart';

class DatePickerField extends StatefulWidget {
  final String hintText;
  final void Function(DateTime)? onDateSelected;

  const DatePickerField({
    super.key,
    required this.hintText,
    this.onDateSelected,
  });

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  DateTime? selectedDate;

  Future<void> _pickDate() async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime(now.year - 18),
      firstDate: DateTime(now.year - 100),
      lastDate: DateTime(now.year - 18),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.kPrimaryColor,
              onPrimary: AppColor.kWhite,
              onSurface: AppColor.kPrimaryTextColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColor.kPrimaryColor,
                textStyle: AppStyle.button,
              ),
            ),
            scaffoldBackgroundColor: AppColor.kBackgroundColor,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
      if (widget.onDateSelected != null) {
        widget.onDateSelected!(picked);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickDate,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: AppColor.kPrimarySoftColor,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today,
              color: AppColor.kSecondaryTextColor,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                selectedDate != null
                    ? DateFormat('yyyy-MM-dd').format(selectedDate!)
                    : widget.hintText,
                style: AppStyle.body.copyWith(
                  color: selectedDate != null
                      ? AppColor.kPrimaryTextColor
                      : AppColor.kSecondaryTextColor,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
