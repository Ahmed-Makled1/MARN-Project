import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/features/property/presentation/ui/models/property_form_state.dart';
import 'package:MARN/features/property/presentation/ui/widgets/pickLocation_screen.dart';
import 'package:MARN/features/property/presentation/ui/widgets/show_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class PropertyDetailsStep extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final PropertyFormState property;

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
  LatLng? _selectedLocation;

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
    widget.property.city = selectedCity.value;
    widget.property.type = selectedType.value;
    _mapController = MapController();
    if (widget.property.latitude != null && widget.property.longitude != null) {
      _selectedLocation = LatLng(
        widget.property.latitude!.toDouble(),
        widget.property.longitude!.toDouble(),
      );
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
              maxLines: 5,
              onChanged: (value) => widget.property.title = value.trim(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a title';
                }
                if (value.length < 10 || value.length > 100) {
                  return 'Title must be between 10 and 100 characters';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            // EnumSelectField<PropertyType>(
            //   items: PropertyType.values,
            //   itemLabel: (value) => value.value,
            //   initialValue: selectedType,
            //   labelText: "Property Type",
            //   onChanged: (value) {
            //     selectedType = value!;
            //     widget.property.type = selectedType.value;
            //     setState(() {});
            //   },
            // ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.address,
              maxLines: 5,
              labelText: "Street Address",
              hintText: "Enter street address",
              onChanged: (value) => widget.property.address = value.trim(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a street address';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            // EnumSelectField<City>(
            //   items: City.values,
            //   itemLabel: (value) => value.value,
            //   initialValue: selectedCity,
            //   labelText: "City",
            //   onChanged: (value) {
            //     selectedCity = value!;
            //     widget.property.city = selectedCity.value;
            //     setState(() {});
            //   },
            // ),

            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.text,
              initialValue: widget.property.state,
              maxLines: 5,
              labelText: "State",
              hintText: "Enter state",
              onChanged: (value) => widget.property.state = value.trim(),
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
              onChanged: (value) => widget.property.zipCode = value.trim(),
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
                    color: AppColors.shadow,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  _selectedLocation != null
                      ? ShowMap(
                          mapController: _mapController,
                          selectedLocation: _selectedLocation!,
                        )
                      : Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "No location selected",
                                style: AppTextStyles.labelLarge,
                              ),
                              const SizedBox(height: 8),
                              Icon(
                                Icons.location_on,
                                size: 40,
                                color: AppColors.error,
                              ),
                            ],
                          ),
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
                          final wasMapRendered = _selectedLocation != null;
                          setState(() {
                            widget.property.latitude = result.latitude;
                            widget.property.longitude = result.longitude;
                            _selectedLocation = result;
                          });
                          if (wasMapRendered) {
                            _mapController.move(result, 13);
                          }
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
              initialValue: widget.property.bedrooms?.toString(),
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
              initialValue: widget.property.bathrooms?.toString(),
              labelText: "Number of bathrooms",
              hintText: "Enter number of bathrooms",
              onChanged: (value) =>
                  widget.property.bathrooms = int.tryParse(value) ?? 0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of bathrooms';
                }
                if (int.parse(value) < 1 || int.parse(value) > 50) {
                  return 'Number of bathrooms must be between 1 and 50';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.numbers,
              initialValue: widget.property.squareMeters?.toString(),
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
              onChanged: (value) => widget.property.description = value.trim(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter description';
                }
                if (value.length < 20 || value.length > 2000) {
                  return 'Description must be between 20 and 2000 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            CustomTextFormField(
              type: CustomTextFormFieldType.number,
              prefixIcon: Icons.group,
              initialValue: widget.property.maxOccupants?.toString(),
              labelText: "Number of People",
              hintText: "Enter number of people",
              onChanged: (value) =>
                  widget.property.maxOccupants = int.tryParse(value) ?? 0,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter number of people allowed';
                }
                if (int.parse(value) < 1 || int.parse(value) > 50) {
                  return 'Number of people must be between 1 and 50';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            SwitchListTile(
              value: widget.property.isShared ?? false,
              onChanged: (value) {
                setState(() {
                  widget.property.isShared = value;
                });
              },
              title: Text(
                (widget.property.isShared ?? false)
                    ? "Shared Property"
                    : "Not Shared Property",
              ),
              secondary: (widget.property.isShared ?? false)
                  ? const Icon(Icons.groups)
                  : const Icon(Icons.person),
              subtitle: Text(
                (widget.property.isShared ?? false)
                    ? "Property can be used by multiple people"
                    : "Property can be used by single person or family",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
