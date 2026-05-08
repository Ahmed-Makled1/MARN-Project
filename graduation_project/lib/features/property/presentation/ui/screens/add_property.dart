import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/property/data/models/property_add_model.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';
import 'package:MARN/features/property/domain/entities/property_edit_entity.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_amenities.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_rules_step.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_details.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_legal_documents.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_photos.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/property_pricing.dart';
import 'package:MARN/features/property/presentation/ui/widgets/steps/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddPropertyScreen extends StatefulWidget {
  AddPropertyScreen({super.key, this.isEdit = false, this.propertyEdit});
  final bool isEdit;
  PropertyEditEntity? propertyEdit;

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  int currentStep = 0;

  final PageController _controller = PageController();

  final formKeyDetails = GlobalKey<FormState>();
  final formKeyAmenities = GlobalKey<FormState>();
  final formKeyPhotos = GlobalKey<FormState>();
  final formKeyPricing = GlobalKey<FormState>();
  final formKeyAvailability = GlobalKey<FormState>();
  final formKeyLegalDocuments = GlobalKey<FormState>();

  late PropertyAddEntity propertyAdd;
  late PropertyEditEntity propertyEdit;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      propertyEdit = widget.propertyEdit!;
    } else {
      propertyAdd = PropertyAddModel.empty();
      // propertyAdd = PropertyAddModel.dummy();
    }
  }

  // ----------------------------
  // VALIDATION
  // ----------------------------
  bool validateCurrentStep() {
    switch (currentStep) {
      case 0:
        return formKeyDetails.currentState?.validate() ?? false;
      case 1:
        return formKeyAmenities.currentState?.validate() ?? false;
      case 2:
        return formKeyPhotos.currentState?.validate() ?? false;
      case 3:
        return formKeyPricing.currentState?.validate() ?? false;
      case 4:
        return formKeyAvailability.currentState?.validate() ?? false;
      case 5:
        return formKeyLegalDocuments.currentState?.validate() ?? false;
      default:
        return false;
    }
  }

  // ----------------------------
  // NAVIGATION
  // ----------------------------
  void nextStep() {
    if (!validateCurrentStep()) return;

    if (currentStep < 5) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      submitProperty();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  // ----------------------------
  // SUBMIT
  // ----------------------------
  void submitProperty() {
    final bloc = context.read<PropertyCubit>();
    bloc.becomeOwner().then((_) {
      bloc.addProperty(property: propertyAdd);
    });
  }

  // ----------------------------
  // UI
  // ----------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(context),
      body: CustomGeneralContainer(
        child: Column(
          children: [
            StepTitle(stepNumber: currentStep),

            const SizedBox(height: 10),

            Expanded(
              child: PageView(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (index) {
                  setState(() => currentStep = index);
                },
                children: [
                  PropertyDetailsStep(
                    formKey: formKeyDetails,
                    property: propertyAdd,
                  ),
                  PropertyAmenitiesStep(
                    formKey: formKeyAmenities,
                    property: propertyAdd,
                  ),
                  PropertyPhotosStep(
                    formKey: formKeyPhotos,
                    property: propertyAdd,
                  ),
                  PropertyPricingStep(
                    formKey: formKeyPricing,
                    property: propertyAdd,
                  ),
                  PropertyRulesStep(
                    formKey: formKeyAvailability,
                    property: propertyAdd,
                  ),
                  PropertyLegalDocumentsStep(
                    formKey: formKeyLegalDocuments,
                    property: propertyAdd,
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  if (currentStep > 0)
                    Expanded(
                      child: CustomGeneralButton(
                        text: "Back",
                        onPressed: previousStep,
                      ),
                    ),
                  if (currentStep > 0) const SizedBox(width: 10),
                  Expanded(
                    child: CustomGeneralButton(
                      text: currentStep == 5 ? "Submit" : "Next",
                      onPressed: nextStep,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
