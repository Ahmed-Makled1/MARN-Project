import 'package:MARN/core/enums/payment_frequency.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/date_picker_field.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:flutter/material.dart';

class BookingBottomSheet extends StatefulWidget {
  final int propertyId;
  final num price;
  final String rentalUnit;

  const BookingBottomSheet({
    super.key,
    required this.propertyId,
    required this.price,
    required this.rentalUnit,
  });

  @override
  State<BookingBottomSheet> createState() => _BookingBottomSheetState();
}

class _BookingBottomSheetState extends State<BookingBottomSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  DateTime? startDate;
  DateTime? endDate;
  late PaymentFrequency paymentFrequency;

  @override
  void initState() {
    super.initState();
    paymentFrequency = PaymentFrequency.values.firstWhere(
      (e) => e.value == widget.rentalUnit,
      orElse: () => PaymentFrequency.monthly,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomGeneralContainer(
      margin: EdgeInsets.zero,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Price: \$${widget.price} EGP',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primarySoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    widget.rentalUnit,
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DatePickerField(
              initialValue: startDate,
              hintText: "Start Date",
              labelText: "Start Date",
              isRequired: true,
              requiredMessage: "Please select a start date",
              onDateSelected: (date) {
                setState(() => startDate = date);
              },
            ),
            const SizedBox(height: 16),
            DatePickerField(
              initialValue: endDate,
              hintText: "End Date",
              labelText: "End Date",
              isRequired: true,
              requiredMessage: "Please select an end date",
              onDateSelected: (date) {
                setState(() => endDate = date);
              },
            ),
            const SizedBox(height: 16),
            EnumSelectField<PaymentFrequency>(
              initialValue: paymentFrequency,
              itemLabel: (PaymentFrequency freq) => freq.value,
              items: PaymentFrequency.values,
              onChanged: (val) {
                if (val != null) setState(() => paymentFrequency = val);
              },
            ),
            const SizedBox(height: 32),
            CustomGeneralButton(
              text: 'Confirm Booking',
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  final requestData = {
                    "propertyId": widget.propertyId,
                    "startDate": startDate!.toUtc().toIso8601String(),
                    "endDate": endDate!.toUtc().toIso8601String(),
                    "paymentFrequency": paymentFrequency.value,
                  };
                  Navigator.pop(context, requestData);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
