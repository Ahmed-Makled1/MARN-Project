import 'package:MARN/core/routes/app_routes.dart' show AppRoutes;
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/features/property/domain/entities/card/owner_property_card_entity.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_card_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OwnerPropertyCard extends StatelessWidget {
  final OwnerPropertyCardEntity property;
  final int index;
  const OwnerPropertyCard({
    super.key,
    required this.property,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final state = context.watch<PropertyCubit>().state;

    bool isActive = property.isActive;
    if (state is PropertyToggleActiveSuccess) {
      isActive = state.isActive;
    }

    bool isOccupied =
        property.activeContracts?.isNotEmpty ??
        property.occupiedPlaces >= property.totalPlaces;

    return PropertyCardLayout(
      property: property,
      statusChip: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        spacing: 2,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.successContainer
                  : AppColors.errorContainer,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              isActive ? "Active" : "Inactive",
              style: TextStyle(
                color: isActive ? AppColors.onSuccess : AppColors.error,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isOccupied
                  ? AppColors.primarySoft
                  : AppColors.availableContainer,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              isOccupied ? "Occupied" : "Available",
              style: TextStyle(
                color: isOccupied ? AppColors.primary : AppColors.available,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: property.status == "Verified"
                  ? AppColors.primarySoft
                  : AppColors.errorContainer,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(
              property.status == "Verified" ? "Verified" : "Not Verified",
              style: TextStyle(
                color: property.status == "Verified"
                    ? AppColors.primary
                    : AppColors.error,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
                extra: EditPropertyScreenArguments(
                  id: property.id,
                  index: index,
                ),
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
