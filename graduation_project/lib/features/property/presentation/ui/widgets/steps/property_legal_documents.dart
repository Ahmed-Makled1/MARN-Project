import 'dart:io';

import 'package:MARN/core/widgets/image_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';

class PropertyLegalDocumentsStep extends StatefulWidget {
  const PropertyLegalDocumentsStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyAddEntity property;
  final GlobalKey<FormState> formKey;

  @override
  State<PropertyLegalDocumentsStep> createState() =>
      _PropertyLegalDocumentsStepState();
}

class _PropertyLegalDocumentsStepState
    extends State<PropertyLegalDocumentsStep> {
  File? proofOfOwnership;
  @override
  void initState() {
    super.initState();
    proofOfOwnership = widget.property.proofOfOwnership;
  }

  @override
  Widget build(BuildContext context) {
    widget.property.proofOfOwnership = proofOfOwnership;
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            FormField<File>(
              initialValue: proofOfOwnership,
              validator: (value) {
                if (value == null) return "Proof of ownership is required";
                return null;
              },
              builder: (state) {
                return ImageCardWidget(
                  imagePath: proofOfOwnership?.path,
                  labelText: "Proof of ownership",
                  width: MediaQuery.of(context).size.width * 0.8,
                  height: MediaQuery.of(context).size.height * 0.5,
                  isEditable: true,
                  isRequired: true,
                  showError: state.hasError,
                  errorText: state.errorText ?? "",
                  onImagePicked: (file) {
                    proofOfOwnership = file;
                    state.didChange(file);
                    setState(() {});
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
