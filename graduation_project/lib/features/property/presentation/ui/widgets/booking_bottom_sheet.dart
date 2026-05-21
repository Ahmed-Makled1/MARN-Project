import 'package:MARN/core/enums/payment_frequency.dart';
import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/build_toster.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/features/booking_contracts_payments/presentation/state_management/cubit/booking_contract_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/smart_range_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingBottomSheet extends StatefulWidget {
  final int propertyId;
  final num price;
  final EnumItem rentalUnit;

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
  String? startDate;
  String? endDate;
  EnumItem? paymentFrequency;
  List<PaymentFrequency> get _allowedPaymentFrequencies {
    switch (widget.rentalUnit.name.toLowerCase()) {
      case 'daily':
        return [PaymentFrequency.oneTime];
      case 'monthly':
        return [PaymentFrequency.oneTime, PaymentFrequency.monthly];
      case 'yearly':
        return [
          PaymentFrequency.oneTime,
          PaymentFrequency.monthly,
          PaymentFrequency.quarterly,
          PaymentFrequency.yearly,
        ];
      default:
        return PaymentFrequency.values;
    }
  }

  @override
  void initState() {
    super.initState();
    paymentFrequency = EnumItem.empty; // Initial value or logic to fetch
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingContractCubit, BookingContractState>(
      listener: (context, state) {
        if (state is CreateBookingSuccess) {
          Navigator.pop(context);
          buildToster(context, message: state.message);
        } else if (state is CreateBookingFailure) {
          Navigator.pop(context);
          buildSnackBar(context, message: state.errorMessage, isError: true);
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            CustomGeneralContainer(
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
                            widget.rentalUnit.displayName,
                            style: AppTextStyles.labelMedium.copyWith(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SmartRangePicker(
                      rentalUnit: widget.rentalUnit,
                      startRequiredMessage: 'Please select a start date',
                      endRequiredMessage: 'Please select an end date',
                      onChanged: ({required start, required end}) {
                        startDate = start;
                        endDate = end;
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'select how you want to pay',
                      textAlign: TextAlign.start,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    EnumSelectField(
                      enumType: EnumType.paymentFrequencies,
                      initialValue: paymentFrequency,
                      filter: (item) => _allowedPaymentFrequencies.any((e) => e.name.toLowerCase() == item.name.toLowerCase()),
                      onChanged: (val) {
                        if (val != null) setState(() => paymentFrequency = val);
                      },
                    ),
                    const SizedBox(height: 32),
                    CustomGeneralButton(
                      text: state is CreateBookingLoading
                          ? 'Booking...'
                          : 'Confirm Booking',
                      isLoading: state is CreateBookingLoading,
                      onPressed: state is CreateBookingLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                context.read<BookingContractCubit>().addBooking(
                                  propertyId: widget.propertyId,
                                  checkInDate: startDate!,
                                  checkOutDate: endDate!,
                                  paymentFrequency: paymentFrequency!,
                                );
                              }
                            },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
