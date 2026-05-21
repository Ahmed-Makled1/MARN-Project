import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/core/enums/utils/enum_helper.dart';
import 'package:MARN/core/widgets/general_box_option.dart';
import 'package:MARN/features/property/presentation/ui/models/property_form_state.dart';
import 'package:flutter/material.dart';

class PropertyAmenitiesStep extends StatefulWidget {
  const PropertyAmenitiesStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyFormState property;
  final GlobalKey<FormState> formKey;

  @override
  State<PropertyAmenitiesStep> createState() => _PropertyAmenitiesStepState();
}

class _PropertyAmenitiesStepState extends State<PropertyAmenitiesStep> {
  Set<String> selectedAmenityNames = {};
  List<EnumItem> amenitiesList = [];

  @override
  void initState() {
    super.initState();
    if (widget.property.isEdit) {
      if (widget.property.existingAmenities.isNotEmpty) {
        final validExisting = widget.property.existingAmenities.where(
          (e) => !widget.property.removedAmenityIds.contains(e.id),
        );
        selectedAmenityNames.addAll(
          validExisting.map((e) => e.amenity.name.toLowerCase()),
        );
      }
      if (widget.property.addedAmenities.isNotEmpty) {
        selectedAmenityNames.addAll(
          widget.property.addedAmenities.map((e) => e.name.toLowerCase()),
        );
      }
    } else {
      if (widget.property.addedAmenities.isNotEmpty) {
        selectedAmenityNames.addAll(
          widget.property.addedAmenities.map((e) => e.name.toLowerCase()),
        );
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (amenitiesList.isEmpty) {
      amenitiesList = EnumHelper.getEnum(context, EnumType.amenityTypes) ?? [];
    }
  }

  void updatePropertyState() {
    if (widget.property.isEdit) {
      widget.property.removedAmenityIds = widget.property.existingAmenities
          .where(
            (e) => !selectedAmenityNames.contains(e.amenity.name.toLowerCase()),
          )
          .map((e) => e.id)
          .toList();

      widget.property.addedAmenities = selectedAmenityNames
          .where(
            (s) => !widget.property.existingAmenities.any(
              (e) => e.amenity.name.toLowerCase() == s,
            ),
          )
          .map(
            (s) => amenitiesList.firstWhere(
              (a) => a.name.toLowerCase() == s,
              orElse: () => EnumItem(id: 0, name: s, displayName: s),
            ),
          )
          .toList();
    } else {
      widget.property.addedAmenities = selectedAmenityNames
          .map(
            (s) => amenitiesList.firstWhere(
              (a) => a.name.toLowerCase() == s,
              orElse: () => EnumItem(id: 0, name: s, displayName: s),
            ),
          )
          .toList();
    }
  }

  IconData getAmenityIcon(String name) {
    switch (name.toLowerCase()) {
      case 'wifi':
        return Icons.wifi;
      case 'parking':
        return Icons.car_rental;
      case 'airconditioning':
        return Icons.air;
      case 'heating':
        return Icons.heat_pump;
      case 'kitchen':
        return Icons.kitchen;
      case 'washer':
        return Icons.local_laundry_service;
      case 'dryer':
        return Icons.dry;
      case 'tv':
        return Icons.tv;
      case 'elevator':
        return Icons.elevator;
      case 'pool':
        return Icons.pool;
      case 'gym':
        return Icons.fitness_center;
      case 'dishwasher':
        return Icons.kitchen;
      case 'microwave':
        return Icons.kitchen;
      case 'refrigerator':
        return Icons.kitchen;
      case 'balcony':
        return Icons.balcony;
      case 'hardwoodfloors':
        return Icons.home_repair_service;
      case 'storagespace':
        return Icons.storage;
      case 'securitysystem':
        return Icons.security;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    updatePropertyState();
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Wrap(
          spacing: 8,
          runSpacing: 12,
          children: amenitiesList.map((amenity) {
            final nameStr = amenity.name.toLowerCase();
            final isSelected = selectedAmenityNames.contains(nameStr);
            return GeneralBoxOption(
              label: amenity.displayName.isNotEmpty
                  ? amenity.displayName
                  : amenity.name,
              icon: getAmenityIcon(amenity.name),
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedAmenityNames.remove(nameStr);
                  } else {
                    selectedAmenityNames.add(nameStr);
                  }
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
