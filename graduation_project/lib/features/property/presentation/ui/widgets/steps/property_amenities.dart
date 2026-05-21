import 'package:MARN/core/enums/amenity_type.dart';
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
  Set<AmenityType> selectedAmenities = {};
  @override
  void initState() {
    super.initState();
    if (widget.property.isEdit) {
      if (widget.property.existingAmenities.isNotEmpty) {
        final validExisting = widget.property.existingAmenities.where(
          (e) => !widget.property.removedAmenityIds.contains(e.id),
        );
        selectedAmenities.addAll(
          validExisting.map(
            (e) => AmenityType.values.firstWhere(
              (element) =>
                  element.value.toLowerCase() == e.amenity.name.toLowerCase(),
              orElse: () => AmenityType.wifi,
            ),
          ),
        );
      }
      if (widget.property.addedAmenities.isNotEmpty) {
        selectedAmenities.addAll(
          widget.property.addedAmenities.map(
            (e) => AmenityType.values.firstWhere(
              (element) => element.value.toLowerCase() == e.name.toLowerCase(),
              orElse: () => AmenityType.wifi,
            ),
          ),
        );
      }
    } else {
      if (widget.property.addedAmenities.isNotEmpty) {
        selectedAmenities.addAll(
          widget.property.addedAmenities.map(
            (e) => AmenityType.values.firstWhere(
              (element) => element.value.toLowerCase() == e.name.toLowerCase(),
              orElse: () => AmenityType.wifi,
            ),
          ),
        );
      }
    }
  }

  void updatePropertyState() {
    final availableAmenities =
        EnumHelper.getEnum(context, EnumType.amenityTypes) ?? [];

    EnumItem getEnumItem(AmenityType type) {
      return availableAmenities.firstWhere(
        (e) => e.name.toLowerCase() == type.value.toLowerCase(),
        orElse: () =>
            EnumItem(id: 0, name: type.value, displayName: type.value),
      );
    }

    if (widget.property.isEdit) {
      widget.property.removedAmenityIds = widget.property.existingAmenities
          .where(
            (e) => !selectedAmenities.any(
              (s) => s.value.toLowerCase() == e.amenity.name.toLowerCase(),
            ),
          )
          .map((e) => e.id)
          .toList();

      widget.property.addedAmenities = selectedAmenities
          .where(
            (s) => !widget.property.existingAmenities.any(
              (e) => e.amenity.name.toLowerCase() == s.value.toLowerCase(),
            ),
          )
          .map((e) => getEnumItem(e))
          .toList();
    } else {
      widget.property.addedAmenities = selectedAmenities
          .map((e) => getEnumItem(e))
          .toList();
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
          children: [
            GeneralBoxOption(
              label: "Wifi",
              icon: Icons.wifi,
              isSelected: selectedAmenities.contains(AmenityType.wifi),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.wifi)) {
                  selectedAmenities.remove(AmenityType.wifi);
                } else {
                  selectedAmenities.add(AmenityType.wifi);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Parking",
              icon: Icons.car_rental,
              isSelected: selectedAmenities.contains(AmenityType.parking),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.parking)) {
                  selectedAmenities.remove(AmenityType.parking);
                } else {
                  selectedAmenities.add(AmenityType.parking);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "AirConditioning",
              icon: Icons.air,
              isSelected: selectedAmenities.contains(
                AmenityType.airConditioning,
              ),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.airConditioning)) {
                  selectedAmenities.remove(AmenityType.airConditioning);
                } else {
                  selectedAmenities.add(AmenityType.airConditioning);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Heating",
              icon: Icons.heat_pump,
              isSelected: selectedAmenities.contains(AmenityType.heating),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.heating)) {
                  selectedAmenities.remove(AmenityType.heating);
                } else {
                  selectedAmenities.add(AmenityType.heating);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Kitchen",
              icon: Icons.kitchen,
              isSelected: selectedAmenities.contains(AmenityType.kitchen),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.kitchen)) {
                  selectedAmenities.remove(AmenityType.kitchen);
                } else {
                  selectedAmenities.add(AmenityType.kitchen);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Washer",
              icon: Icons.local_laundry_service,
              isSelected: selectedAmenities.contains(AmenityType.washer),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.washer)) {
                  selectedAmenities.remove(AmenityType.washer);
                } else {
                  selectedAmenities.add(AmenityType.washer);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Dryer",
              icon: Icons.dry,
              isSelected: selectedAmenities.contains(AmenityType.dryer),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.dryer)) {
                  selectedAmenities.remove(AmenityType.dryer);
                } else {
                  selectedAmenities.add(AmenityType.dryer);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Tv",
              icon: Icons.tv,
              isSelected: selectedAmenities.contains(AmenityType.tv),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.tv)) {
                  selectedAmenities.remove(AmenityType.tv);
                } else {
                  selectedAmenities.add(AmenityType.tv);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Elevator",
              icon: Icons.elevator,
              isSelected: selectedAmenities.contains(AmenityType.elevator),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.elevator)) {
                  selectedAmenities.remove(AmenityType.elevator);
                } else {
                  selectedAmenities.add(AmenityType.elevator);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Pool",
              icon: Icons.pool,
              isSelected: selectedAmenities.contains(AmenityType.pool),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.pool)) {
                  selectedAmenities.remove(AmenityType.pool);
                } else {
                  selectedAmenities.add(AmenityType.pool);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Gym",
              icon: Icons.fitness_center,
              isSelected: selectedAmenities.contains(AmenityType.gym),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.gym)) {
                  selectedAmenities.remove(AmenityType.gym);
                } else {
                  selectedAmenities.add(AmenityType.gym);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Dishwasher",
              icon: Icons.kitchen,
              isSelected: selectedAmenities.contains(AmenityType.dishwasher),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.dishwasher)) {
                  selectedAmenities.remove(AmenityType.dishwasher);
                } else {
                  selectedAmenities.add(AmenityType.dishwasher);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Microwave",
              icon: Icons.kitchen,
              isSelected: selectedAmenities.contains(AmenityType.microwave),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.microwave)) {
                  selectedAmenities.remove(AmenityType.microwave);
                } else {
                  selectedAmenities.add(AmenityType.microwave);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Refrigerator",
              icon: Icons.kitchen,
              isSelected: selectedAmenities.contains(AmenityType.refrigerator),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.refrigerator)) {
                  selectedAmenities.remove(AmenityType.refrigerator);
                } else {
                  selectedAmenities.add(AmenityType.refrigerator);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "Balcony",
              icon: Icons.balcony,
              isSelected: selectedAmenities.contains(AmenityType.balcony),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.balcony)) {
                  selectedAmenities.remove(AmenityType.balcony);
                } else {
                  selectedAmenities.add(AmenityType.balcony);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "HardwoodFloors",
              icon: Icons.home_repair_service,
              isSelected: selectedAmenities.contains(
                AmenityType.hardwoodFloors,
              ),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.hardwoodFloors)) {
                  selectedAmenities.remove(AmenityType.hardwoodFloors);
                } else {
                  selectedAmenities.add(AmenityType.hardwoodFloors);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "StorageSpace",
              icon: Icons.storage,
              isSelected: selectedAmenities.contains(AmenityType.storageSpace),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.storageSpace)) {
                  selectedAmenities.remove(AmenityType.storageSpace);
                } else {
                  selectedAmenities.add(AmenityType.storageSpace);
                }
                setState(() {});
              },
            ),
            GeneralBoxOption(
              label: "SecuritySystem",
              icon: Icons.security,
              isSelected: selectedAmenities.contains(
                AmenityType.securitySystem,
              ),
              onTap: () {
                if (selectedAmenities.contains(AmenityType.securitySystem)) {
                  selectedAmenities.remove(AmenityType.securitySystem);
                } else {
                  selectedAmenities.add(AmenityType.securitySystem);
                }
                setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}
