import 'package:MARN/features/property/domain/entities/card/base_property_card.dart';
import 'package:MARN/features/property/presentation/ui/widgets/owner_property_card.dart';
import 'package:MARN/features/property/presentation/ui/widgets/viewer_property_card.dart';
import 'package:flutter/material.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key, required this.property});

  final BasePropertyCard property;

  @override
  Widget build(BuildContext context) {
    if (property.isOwner) {
      return OwnerPropertyCard(property: property.asOwner!);
    } else {
      return ViewerPropertyCard(property: property.asViewer!);
    }
  }
}
