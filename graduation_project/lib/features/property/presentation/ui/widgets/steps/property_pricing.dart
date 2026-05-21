import 'package:MARN/core/enums/models/enum_type.dart';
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
  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            EnumSelectField(
              enumType: EnumType.rentalUnits,
              initialValue: widget.property.rentalUnit,
              labelText: "Billing Cycle",
              onChanged: (value) {
                if (value != null) {
                  widget.property.rentalUnit = value;
                  setState(() {});
                }
              },
            ),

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
