import 'package:MARN/core/routes/app_routes.dart' show AppRoutes;
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/property/domain/entities/card/owner_property_card_entity.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_card_layout.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OwnerPropertyCard extends StatelessWidget {
  final OwnerPropertyCardEntity property;
  const OwnerPropertyCard({super.key, required this.property});

  @override
  Widget build(BuildContext context) {
    bool isOccupied =
        property.activeContracts.isNotEmpty ||
        property.occupiedPlaces >= property.totalPlaces;

    return PropertyCardLayout(
      property: property,
      statusChip: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isOccupied
              ? AppColors.successContainer
              : AppColors.availableContainer,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          isOccupied ? "Occupied" : "Available",
          style: TextStyle(
            color: isOccupied ? AppColors.onSuccess : AppColors.available,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      extraInfoRow: [
        PropertyCardInfoItem(
          title: "Views",
          value: property.views.toString(),
          icon: Icons.remove_red_eye_outlined,
        ),
      ],
      bottomInfoRow: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.people_outline, size: 18),
            const SizedBox(width: 6),
            Text(
              "Occupied: ${property.occupiedPlaces} / ${property.totalPlaces}",
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ],
      extraActions: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              context.push(
                AppRoutes.editPropertyManageScreen,
                extra: EditPropertyManageScreenArguments(id: property.id),
              );
            },
            child: const Text("Edit"),
          ),
        ),
        const SizedBox(width: 10),
      ],
    );
  }
}
