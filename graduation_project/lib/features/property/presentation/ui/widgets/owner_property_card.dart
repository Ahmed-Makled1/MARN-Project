import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/owner_property_card_entity.dart';

class OwnerPropertyCard extends StatelessWidget {
  const OwnerPropertyCard({super.key, required this.property});

  final OwnerPropertyCardEntity property;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final bool isOccupied =
        property.activeContracts.isNotEmpty ||
        property.occupiedPlaces >= property.totalPlaces;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// الصورة فوق
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: CachedNetworkImage(
              imageUrl: property.imagePath,
              width: double.infinity,
              height: 180,
              fit: BoxFit.cover,
              memCacheWidth: 1000,
              placeholder: (context, url) => Container(
                height: 180,
                color: colorScheme.surfaceContainerHighest,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 180,
                color: colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.image_not_supported_outlined),
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// Title + status
          Row(
            children: [
              Expanded(
                child: Text(
                  property.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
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
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  isOccupied ? "Occupied" : "Available",
                  style: TextStyle(
                    color: isOccupied ? Colors.green : Colors.orange,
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
            "${property.address} • ${property.type}",
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 14),

          /// Info row
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              /// Monthly Rent من rentalUnit
              _InfoItem(
                title: "${property.rentalUnit} Rent",
                value: "${property.price} EGP",
                colorScheme: colorScheme,
                textTheme: textTheme,
                isPrimary: true,
              ),

              _InfoItem(
                title: "Views",
                value: property.views.toString(),
                icon: Icons.remove_red_eye_outlined,
                colorScheme: colorScheme,
                textTheme: textTheme,
              ),

              _InfoItem(
                title: "Rating",
                value: "${property.averageRating} (${property.ratings})",
                icon: Icons.star_outline,
                colorScheme: colorScheme,
                textTheme: textTheme,
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// totalPlaces (عدد السكان)
          Row(
            children: [
              const Icon(Icons.people_outline, size: 18),
              const SizedBox(width: 6),
              Text(
                "Occupied: ${property.occupiedPlaces} / ${property.totalPlaces}",
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          /// actions
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text("Edit"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: () {},
                  child: const Text("View Details"),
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
    required this.colorScheme,
    required this.textTheme,
    this.icon,
    this.isPrimary = false,
  });

  final String title;
  final String value;
  final IconData? icon;
  final bool isPrimary;
  final ColorScheme colorScheme;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: 4),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 4),
            ],

            Text(
              value,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: isPrimary ? colorScheme.primary : colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
