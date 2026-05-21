import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/presentation/ui/models/property_form_state.dart';

class PropertyPricingStep extends StatefulWidget {
  const PropertyPricingStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyFormState property;
  final GlobalKey<FormState> formKey;

  @override
  State<PropertyPricingStep> createState() => _PropertyPricingStepState();
}

class _PropertyPricingStepState extends State<PropertyPricingStep> {
  RentalUnit selectedRentalUnit = RentalUnit.monthly;

  @override
  void initState() {
    super.initState();
    if (widget.property.rentalUnit != null) {
      selectedRentalUnit = RentalUnit.values.firstWhere(
        (e) => e.value == widget.property.rentalUnit,
        orElse: () => RentalUnit.monthly,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    widget.property.rentalUnit = selectedRentalUnit.value;
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // EnumSelectField<RentalUnit>(
            //   items: RentalUnit.values,
            //   itemLabel: (value) => value.value,
            //   initialValue: selectedRentalUnit,
            //   labelText: "Billing Cycle",
            //   onChanged: (value) {
            //     if (value != null) {
            //       selectedRentalUnit = value;
            //       widget.property.rentalUnit = selectedRentalUnit.value;
            //       setState(() {});
            //     }
            //   },
            // ),

            const SizedBox(height: 12),

            CustomTextFormField(
              labelText: "Price (EGP)",
              hintText: "e.g. 3000",
              type: CustomTextFormFieldType.number,
              initialValue: widget.property.price?.toString(),
              validator: (value) {
                if (value == null || value.isEmpty) return "Required";
                if (double.tryParse(value) == null) {
                  return "Enter a valid number";
                }
                return null;
              },
              onChanged: (value) {
                widget.property.price = double.tryParse(value);
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
