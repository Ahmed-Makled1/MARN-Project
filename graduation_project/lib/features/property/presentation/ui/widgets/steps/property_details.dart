import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/features/property/domain/entities/property_add_edit_entity.dart';
import 'package:MARN/features/property/presentation/ui/widgets/pickLocation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PropertyDetailsStep extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final PropertyAddEditEntity property;

  const PropertyDetailsStep({
    super.key,
    required this.formKey,
    required this.property,
  });

  @override
  State<PropertyDetailsStep> createState() => _PropertyDetailsStepState();
}

class _PropertyDetailsStepState extends State<PropertyDetailsStep> {
  late PropertyType selectedType;
  late City selectedCity;
  late final MapController _mapController;
  late LatLng _selectedLocation;

  @override
  void initState() {
    super.initState();
    selectedType = PropertyType.values.firstWhere(
      (e) => e.value == widget.property.type,
      orElse: () => PropertyType.apartment,
    );
    selectedCity = City.values.firstWhere(
      (e) => e.value == widget.property.city,
      orElse: () => City.cairo,
    );
    _mapController = MapController();
    if (widget.property.latitude != 0 && widget.property.longitude != 0) {
      _selectedLocation = LatLng(
        widget.property.latitude.toDouble(),
        widget.property.longitude.toDouble(),
      );
    } else {
      _selectedLocation = const LatLng(30.0444, 31.2357);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.title,
              labelText: "Title",
              hintText: "Enter property title",
              onChanged: (value) => widget.property.title = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            EnumSelectField<PropertyType>(
              items: PropertyType.values,
              itemLabel: (value) => value.value,
              initialValue: selectedType,
              labelText: "Property Type",
              onChanged: (value) => widget.property.type = selectedType.value,
            ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.address,
              labelText: "Street Address",
              hintText: "Enter street address",
              onChanged: (value) => widget.property.address = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a street address';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            EnumSelectField<City>(
              items: City.values,
              itemLabel: (value) => value.value,
              initialValue: selectedCity,
              labelText: "City",
              onChanged: (value) => widget.property.city = selectedCity.value,
            ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.state,
              labelText: "State",
              hintText: "Enter state",
              onChanged: (value) => widget.property.state = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter state';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.location_on,
              initialValue: widget.property.zipCode,
              labelText: "Zip Code",
              hintText: "Enter zip code",
              onChanged: (value) => widget.property.zipCode = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter zip code';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            Container(
              height: 200,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  FlutterMap(
                    mapController: _mapController,
                    options: MapOptions(
                      initialCenter: _selectedLocation,
                      initialZoom: 13,
                      interactionOptions: const InteractionOptions(
                        flags: InteractiveFlag.none,
                      ),
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png",
                        subdomains: const ['a', 'b', 'c', 'd'],
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: _selectedLocation,
                            width: 40,
                            height: 40,
                            child: const Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 40,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Positioned(
                    bottom: 10,
                    right: 10,
                    child: FloatingActionButton.extended(
                      heroTag: 'pick_location_btn',
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                PickLocationScreen(property: widget.property),
                          ),
                        );
                        if (result != null && result is LatLng) {
                          setState(() {
                            widget.property.latitude = result.latitude;
                            widget.property.longitude = result.longitude;
                            _selectedLocation = result;
                            _mapController.move(_selectedLocation, 13);
                          });
                        }
                      },
                      icon: const Icon(Icons.edit_location_alt),
                      label: const Text('Change Location'),
                      backgroundColor: Theme.of(context).primaryColor,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.numbers,
              initialValue: widget.property.bedrooms == 0
                  ? ''
                  : widget.property.bedrooms.toString(),
              labelText: "Number of bedrooms",
              hintText: "Enter number of bedrooms",
              onChanged: (value) =>
                  widget.property.bedrooms = int.tryParse(value) ?? 0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of bedrooms';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.numbers,
              initialValue: widget.property.bathrooms == 0
                  ? ''
                  : widget.property.bathrooms.toString(),
              labelText: "Number of bathrooms",
              hintText: "Enter number of bathrooms",
              onChanged: (value) =>
                  widget.property.bathrooms = int.tryParse(value) ?? 0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of bathrooms';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.numbers,
              initialValue: widget.property.squareMeters == 0
                  ? ''
                  : widget.property.squareMeters.toString(),
              labelText: "Square meters",
              hintText: "Enter square meters",
              onChanged: (value) =>
                  widget.property.squareMeters = double.tryParse(value) ?? 0.0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter square meters';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.description,
              labelText: "Description",
              hintText: "Enter description",
              maxLines: 5,
              onChanged: (value) => widget.property.description = value,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter description';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.group,
              initialValue: widget.property.maxOccupants == 0
                  ? ''
                  : widget.property.maxOccupants.toString(),
              labelText: "Number of People",
              hintText: "Enter number of people",
              onChanged: (value) =>
                  widget.property.maxOccupants = int.tryParse(value) ?? 0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of people allowed';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            SwitchListTile(
              value: widget.property.isShared,
              onChanged: (value) {
                setState(() {
                  widget.property.isShared = value;
                });
              },
              title: Text(
                widget.property.isShared
                    ? "Shared Property"
                    : "Not Shared Property",
              ),
              secondary: widget.property.isShared
                  ? const Icon(Icons.groups)
                  : const Icon(Icons.person),
              subtitle: Text(
                widget.property.isShared
                    ? "Property can be used by multiple people"
                    : "Property can be used by single person",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
