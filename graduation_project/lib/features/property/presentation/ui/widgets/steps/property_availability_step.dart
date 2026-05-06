import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';

class PropertyAvailabilityStep extends StatelessWidget {
  const PropertyAvailabilityStep({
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
