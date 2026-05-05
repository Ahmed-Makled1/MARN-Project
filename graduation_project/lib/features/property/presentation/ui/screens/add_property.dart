import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/property/data/models/property_add_edit_model.dart';
import 'package:MARN/features/property/domain/entities/property_add_edit_entity.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_amenities.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_availability_step.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_details.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_legal_documents.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_photos.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_pricing.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/step_title.dart';
import 'package:flutter/material.dart';

class AddPropertyScreen extends StatefulWidget {
  const AddPropertyScreen({super.key});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  int currentStep = 0;

  final formKeyDetails = GlobalKey<FormState>();
  final formKeyAmenities = GlobalKey<FormState>();
  final formKeyPhotos = GlobalKey<FormState>();
  final formKeyPricing = GlobalKey<FormState>();
  final formKeyAvailability = GlobalKey<FormState>();
  final formKeyLegalDocuments = GlobalKey<FormState>();

  late PropertyAddEditEntity property;

  List<Step> get steps => [
    Step(
      title: StepTitle(icon: Icons.home_outlined, title: "Property Details"),
      isActive: currentStep >= 0,
      content: PropertyDetailsStep(formKey: formKeyDetails, property: property),
    ),
    Step(
      title: StepTitle(icon: Icons.check_circle_outline, title: "Amenities"),
      isActive: currentStep >= 1,
      content: PropertyAmenitiesStep(
        formKey: formKeyAmenities,
        property: property,
      ),
    ),
    Step(
      title: StepTitle(icon: Icons.file_upload_outlined, title: "Photos"),
      isActive: currentStep >= 2,
      content: PropertyPhotosStep(formKey: formKeyPhotos, property: property),
    ),
    Step(
      title: StepTitle(icon: Icons.attach_money, title: "Pricing"),
      isActive: currentStep >= 3,
      content: PropertyPricingStep(formKey: formKeyPricing, property: property),
    ),
    Step(
      title: StepTitle(icon: Icons.calendar_today, title: "Availability"),
      isActive: currentStep >= 4,
      content: PropertyAvailabilityStep(
        formKey: formKeyAvailability,
        property: property,
      ),
    ),
    Step(
      title: StepTitle(icon: Icons.description, title: "Legal documents"),
      isActive: currentStep >= 5,
      content: PropertyLegalDocumentsStep(
        formKey: formKeyLegalDocuments,
        property: property,
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    property = PropertyAddEditModel.empty();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(context),
      body: CustomGeneralContainer(
        child: Stepper(
          currentStep: currentStep,
          steps: steps,
          // type: StepperType.horizontal,
          controlsBuilder: (context, details) {
            final isLastStep = currentStep == steps.length - 1;
            return Row(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.35,
                  child: CustomGeneralButton(
                    backgroundColor: AppColors.primary,
                    textColor: AppColors.primaryDark,
                    text: isLastStep ? "Submit" : "Next",
                    onPressed: details.onStepContinue!,
                  ),
                ),
                const SizedBox(width: 10),
                if (details.currentStep > 0)
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.15,
                    child: CustomGeneralButton(
                      onPressed: details.onStepCancel!,
                      text: "Back",
                    ),
                  ),
              ],
            );
          },
          onStepContinue: () {
            // switch (currentStep) {
            //   case 0:
            //     if (!formKeyDetails.currentState!.validate()) return;
            //     break;
            //   case 1:
            //     if (!formKeyAmenities.currentState!.validate()) return;
            //     break;
            //   case 2:
            //     if (!formKeyPhotos.currentState!.validate()) return;
            //     break;
            //   case 3:
            //     if (!formKeyPricing.currentState!.validate()) return;
            //     break;
            //   case 4:
            //     if (!formKeyAvailability.currentState!.validate()) return;
            //     break;
            //   case 5:
            //     if (!formKeyLegalDocuments.currentState!.validate()) return;
            //     break;
            // }
            if (currentStep < steps.length - 1) {
              setState(() => currentStep++);
            } else {
              submitProperty();
            }
          },
          onStepCancel: () {
            if (currentStep > 0) {
              setState(() => currentStep--);
            }
          },
        ),
      ),
    );
  }

  void submitProperty() {
    // TODO: submit property
  }
}
