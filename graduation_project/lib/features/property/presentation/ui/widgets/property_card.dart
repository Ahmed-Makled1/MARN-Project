import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/image_card_widget.dart';
import 'package:MARN/features/property/domain/entities/card/base_property_card.dart';
import 'package:MARN/features/property/domain/entities/card/owner_property_card_entity.dart';
import 'package:MARN/features/property/domain/entities/card/property_card_entity.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/love_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PropertyCard extends StatefulWidget {
  const PropertyCard({super.key, required this.property});

  final BasePropertyCard property;

  @override
  State<PropertyCard> createState() => _PropertyCardState();
}

class _PropertyCardState extends State<PropertyCard> {
  late OwnerPropertyCardEntity owner;
  late PropertyCardEntity viewer;
  late bool isOccupied;

  @override
  void initState() {
    super.initState();
    if (widget.property.isOwner) {
      owner = widget.property.asOwner!;
      isOccupied =
          owner.activeContracts.isNotEmpty ||
          owner.occupiedPlaces >= owner.totalPlaces;
    } else if (widget.property.isViewer) {
      viewer = widget.property.asViewer!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomGeneralContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ImageCardWidget(
                imagePath: widget.property.imagePath,
                width: double.infinity,
                height: 180,
              ),
              Positioned(
                top: 12,
                right: 12,
                child: LoveButton(
                  isLiked: widget.property.isSaved,
                  onPressed: () {
                    context.read<PropertyCubit>().toggleSaveProperty(
                      propertyId: widget.property.id,
                    );
                    setState(() {
                      widget.property.isSaved = !widget.property.isSaved;
                    });
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// Title + status
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.property.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleMedium,
                ),
              ),

              const SizedBox(width: 10),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isOccupied
                      ? AppColors.successContainer
                      : AppColors.availableContainer,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  isOccupied ? "Occupied" : "Available",
                  style: TextStyle(
                    color: isOccupied
                        ? AppColors.onSuccess
                        : AppColors.available,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          /// Address + type
          Text(
            "${widget.property.address} • ${widget.property.type}",
            style: AppTextStyles.bodyMedium,
          ),

          const SizedBox(height: 14),

          /// Info row
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              _InfoItem(
                title: "${widget.property.rentalUnit} Rent",
                value: "${widget.property.price} EGP",
                isPrimary: true,
              ),
              if (widget.property.isOwner) ...[
                _InfoItem(
                  title: "Views",
                  value: owner.views.toString(),
                  icon: Icons.remove_red_eye_outlined,
                ),
              ],

              _InfoItem(
                title: "Rating",
                value:
                    "${widget.property.averageRating} (${widget.property.ratings})",
                icon: Icons.star_outline,
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// totalPlaces (عدد السكان)
          if (widget.property.isOwner) ...[
            Row(
              children: [
                const Icon(Icons.people_outline, size: 18),
                const SizedBox(width: 6),
                Text(
                  "Occupied: ${owner.occupiedPlaces} / ${owner.totalPlaces}",
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ],

          const SizedBox(height: 14),

          /// actions
          Row(
            children: [
              if (widget.property.isOwner) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("Edit"),
                  ),
                ),
              ],
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: () async {
                    bool? liked = await context.push(
                      AppRoutes.viewPropertyDetailsScreen,
                      extra: ViewPropertyDetailsScreenArguments(
                        id: widget.property.id,
                      ),
                    );
                    if (liked != null) {
                      setState(() {
                        widget.property.isSaved = liked;
                      });
                    }
                  },
                  child: const Text("View"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.title,
    required this.value,
    this.icon,
    this.isPrimary = false,
  });

  final String title;
  final String value;
  final IconData? icon;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.bodyMedium),

        const SizedBox(height: 4),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: AppColors.primary),
              const SizedBox(width: 4),
            ],

            Text(
              value,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w700,
                color: isPrimary ? AppColors.primary : AppColors.darkGray,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
