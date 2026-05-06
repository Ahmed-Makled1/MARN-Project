import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';

class PropertyLegalDocumentsStep extends StatelessWidget {
  const PropertyLegalDocumentsStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyAddEntity property;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
