import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/property/domain/entities/card/viewer_property_card_entity.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_card_layout.dart';
import 'package:flutter/material.dart';

class ViewerPropertyCard extends StatelessWidget {
  final ViewerPropertyCardEntity property;
  const ViewerPropertyCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    return PropertyCardLayout(
      property: property,
      extraInfoRow: [],
      bottomInfoRow: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.people_outline, size: 18),
            const SizedBox(width: 6),
            Text(
              "Max Occupants: ${property.maxOccupants}",
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bed_outlined, size: 18),
            const SizedBox(width: 6),
            Text("${property.bedrooms} Beds", style: AppTextStyles.bodyMedium),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.bathtub_outlined, size: 18),
            const SizedBox(width: 6),
            Text(
              "${property.bathrooms} Baths",
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }
}
