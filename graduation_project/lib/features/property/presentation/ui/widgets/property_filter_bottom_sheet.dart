import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/features/property/domain/entities/property_search_parameters.dart';
import 'package:MARN/features/property/presentation/ui/models/property_form_state.dart';
import 'package:MARN/features/property/presentation/ui/widgets/amenity_box.dart';
import 'package:MARN/features/property/presentation/ui/widgets/pickLocation_screen.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class PropertyFilterBottomSheet extends StatefulWidget {
  final PropertySearchParameters initialParams;
  final ValueChanged<PropertySearchParameters> onApply;
  final ScrollController scrollController;

  const PropertyFilterBottomSheet({
    super.key,
    required this.initialParams,
    required this.onApply,
    required this.scrollController,
  });

  @override
  State<PropertyFilterBottomSheet> createState() =>
      _PropertyFilterBottomSheetState();
}

class _PropertyFilterBottomSheetState extends State<PropertyFilterBottomSheet> {
  late String? keyword;
  late City? city;
  late Governorate? governorate;
  late PropertyType? type;
  late RentalUnit? rentalUnit;
  late PropertySortByOption? sortBy;
  late bool? sortAscending;
  late double? minPrice;
  late double? maxPrice;
  late int? minBedrooms;
  late int? minBeds;
  late int? minBathrooms;
  late int? minMaxOccupants;
  late double? minSquareMeters;
  late double? maxSquareMeters;
  late double? minRating;
  late bool? isShared;
  late double? latitude;
  late double? longitude;
  late double? radiusKm;
  List<String> selectedAmenities = [];

  final List<String> amenitiesList = [
    "Wifi",
    "Parking",
    "AirConditioning",
    "Heating",
    "Tv",
    "Elevator",
    "Pool",
    "Gym",
    "Kitchen",
    "Dishwasher",
    "Microwave",
    "Refrigerator",
    "Washer",
    "Dryer",
    "Balcony",
    "HardwoodFloors",
    "StorageSpace",
    "SecuritySystem",
  ];

  @override
  void initState() {
    super.initState();
    keyword = widget.initialParams.keyword;

    city = widget.initialParams.city != null
        ? City.values
              .where((e) => e.value == widget.initialParams.city)
              .firstOrNull
        : null;
    governorate = widget.initialParams.governorate != null
        ? Governorate.values
              .where((e) => e.value == widget.initialParams.governorate)
              .firstOrNull
        : null;
    type = widget.initialParams.type != null
        ? PropertyType.values
              .where((e) => e.value == widget.initialParams.type)
              .firstOrNull
        : null;
    rentalUnit = widget.initialParams.rentalUnit != null
        ? RentalUnit.values
              .where((e) => e.value == widget.initialParams.rentalUnit)
              .firstOrNull
        : null;
    sortBy = widget.initialParams.sortBy != null
        ? PropertySortByOption.values
              .where((e) => e.value == widget.initialParams.sortBy)
              .firstOrNull
        : null;

    sortAscending = widget.initialParams.sortAscending;
    minPrice = widget.initialParams.minPrice;
    maxPrice = widget.initialParams.maxPrice;
    minBedrooms = widget.initialParams.minBedrooms;
    minBeds = widget.initialParams.minBeds;
    minBathrooms = widget.initialParams.minBathrooms;
    minMaxOccupants = widget.initialParams.minMaxOccupants;
    minSquareMeters = widget.initialParams.minSquareMeters;
    maxSquareMeters = widget.initialParams.maxSquareMeters;
    minRating = widget.initialParams.minRating;
    isShared = widget.initialParams.isShared;
    latitude = widget.initialParams.latitude;
    longitude = widget.initialParams.longitude;
    radiusKm = widget.initialParams.radiusKm;
    selectedAmenities = widget.initialParams.amenities != null
        ? List.from(widget.initialParams.amenities!)
        : [];
  }

  void _pickLocation() async {
    final formState = PropertyFormState.empty();
    if (latitude != null && longitude != null) {
      formState.latitude = latitude;
      formState.longitude = longitude;
    }
    final LatLng? result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PickLocationScreen(property: formState),
      ),
    );
    if (result != null) {
      setState(() {
        latitude = result.latitude;
        longitude = result.longitude;
        if (radiusKm == null) radiusKm = 10;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Filters", style: AppTextStyles.bodyLarge),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: ListView(
              controller: widget.scrollController,
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _buildSectionTitle("Sorting"),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: EnumSelectField<PropertySortByOption>(
                        labelText: "Sort By",
                        items: PropertySortByOption.values,
                        initialValue: sortBy,
                        itemLabel: (e) => e.value,
                        onChanged: (v) => setState(() => sortBy = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildDropdown(
                        "Order",
                        sortAscending == null
                            ? null
                            : (sortAscending! ? "Ascending" : "Descending"),
                        ["Ascending", "Descending"],
                        (v) {
                          if (v == null)
                            setState(() => sortAscending = null);
                          else
                            setState(() => sortAscending = v == "Ascending");
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("Location"),
                Row(
                  children: [
                    Expanded(
                      child: EnumSelectField<Governorate>(
                        labelText: "Governorate",
                        items: Governorate.values,
                        initialValue: governorate,
                        itemLabel: (e) => e.value.replaceAll('Governorate', ''),
                        onChanged: (v) => setState(() => governorate = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: EnumSelectField<City>(
                        labelText: "City",
                        items: City.values,
                        initialValue: city,
                        itemLabel: (e) => e.value,
                        onChanged: (v) => setState(() => city = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Map Search",
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _pickLocation,
                            icon: const Icon(Icons.map),
                            label: Text(
                              latitude != null ? "Change" : "Select on Map",
                            ),
                          ),
                        ],
                      ),
                      if (latitude != null && longitude != null) ...[
                        Text(
                          "Selected: ${latitude!.toStringAsFixed(4)}, ${longitude!.toStringAsFixed(4)}",
                          style: AppTextStyles.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "Radius (Km): ",
                              style: AppTextStyles.bodyMedium,
                            ),
                            Expanded(
                              child: Slider(
                                value: radiusKm ?? 10,
                                min: 1,
                                max: 100,
                                divisions: 99,
                                label: "${radiusKm?.round() ?? 10} km",
                                onChanged: (val) {
                                  setState(() {
                                    radiusKm = val;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("Property Details"),
                EnumSelectField<PropertyType>(
                  labelText: "Property Type",
                  items: PropertyType.values,
                  initialValue: type,
                  itemLabel: (e) => e.value,
                  onChanged: (v) => setState(() => type = v),
                ),
                const SizedBox(height: 16),
                EnumSelectField<RentalUnit>(
                  labelText: "Rental Unit",
                  items: RentalUnit.values,
                  initialValue: rentalUnit,
                  itemLabel: (e) => e.value,
                  onChanged: (v) => setState(() => rentalUnit = v),
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: Text(
                    "Is Shared Property?",
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  contentPadding: EdgeInsets.zero,
                  activeColor: AppColors.primary,
                  value: isShared ?? false,
                  onChanged: (val) {
                    setState(() {
                      isShared = val ? true : null;
                    });
                  },
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("Pricing & Rating"),
                Row(
                  children: [
                    Expanded(
                      child: _buildNumberField(
                        "Min Price",
                        minPrice,
                        (v) => setState(() => minPrice = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildNumberField(
                        "Max Price",
                        maxPrice,
                        (v) => setState(() => maxPrice = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      "Min Rating: ",
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: Slider(
                        value: minRating ?? 0,
                        min: 0,
                        max: 5,
                        divisions: 5,
                        label: minRating == 0 || minRating == null
                            ? "Any"
                            : minRating.toString(),
                        onChanged: (val) {
                          setState(() {
                            minRating = val == 0 ? null : val;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("Capacity & Space"),
                Row(
                  children: [
                    Expanded(
                      child: _buildIntField(
                        "Min Bedrooms",
                        minBedrooms,
                        (v) => setState(() => minBedrooms = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildIntField(
                        "Min Beds",
                        minBeds,
                        (v) => setState(() => minBeds = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildIntField(
                        "Min Bathrooms",
                        minBathrooms,
                        (v) => setState(() => minBathrooms = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildIntField(
                        "Max Occupants",
                        minMaxOccupants,
                        (v) => setState(() => minMaxOccupants = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildNumberField(
                        "Min Sq Meters",
                        minSquareMeters,
                        (v) => setState(() => minSquareMeters = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildNumberField(
                        "Max Sq Meters",
                        maxSquareMeters,
                        (v) => setState(() => maxSquareMeters = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                _buildSectionTitle("Amenities"),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: amenitiesList.map((amenity) {
                    final isSelected = selectedAmenities.contains(amenity);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selectedAmenities.remove(amenity);
                          } else {
                            selectedAmenities.add(amenity);
                          }
                        });
                      },
                      child: Stack(
                        children: [
                          Opacity(
                            opacity: isSelected ? 1.0 : 0.6,
                            child: AmenityBox(label: amenity),
                          ),
                          if (isSelected)
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Icon(
                                Icons.check_circle,
                                color: AppColors.primary,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            decoration: const BoxDecoration(
              color: AppColors.background,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: AppColors.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        keyword = null;
                        city = null;
                        governorate = null;
                        type = null;
                        rentalUnit = null;
                        sortBy = null;
                        sortAscending = null;
                        minPrice = null;
                        maxPrice = null;
                        minBedrooms = null;
                        minBeds = null;
                        minBathrooms = null;
                        minMaxOccupants = null;
                        minSquareMeters = null;
                        maxSquareMeters = null;
                        minRating = null;
                        isShared = null;
                        latitude = null;
                        longitude = null;
                        radiusKm = null;
                        selectedAmenities.clear();
                      });
                    },
                    child: Text("Clear All", style: AppTextStyles.bodyMedium),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: CustomGeneralButton(
                    text: "Apply Filters",
                    onPressed: () {
                      final params = PropertySearchParameters(
                        keyword: keyword,
                        city: city?.value,
                        governorate: governorate?.value,
                        type: type?.value,
                        rentalUnit: rentalUnit?.value,
                        sortBy: sortBy?.value,
                        sortAscending: sortAscending,
                        minPrice: minPrice,
                        maxPrice: maxPrice,
                        minBedrooms: minBedrooms,
                        minBeds: minBeds,
                        minBathrooms: minBathrooms,
                        minMaxOccupants: minMaxOccupants,
                        minSquareMeters: minSquareMeters,
                        maxSquareMeters: maxSquareMeters,
                        minRating: minRating,
                        isShared: isShared,
                        latitude: latitude,
                        longitude: longitude,
                        radiusKm: radiusKm,
                        amenities: selectedAmenities.isNotEmpty
                            ? selectedAmenities
                            : null,
                      );
                      widget.onApply(params);
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(title, style: AppTextStyles.bodyLarge),
    );
  }

  Widget _buildDropdown(
    String label,
    String? value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodyLarge),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              hint: Text("Select", style: AppTextStyles.bodyHint),
              items: [
                const DropdownMenuItem<String>(value: null, child: Text("Any")),
                ...options.map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e,
                      style: value == e
                          ? AppTextStyles.bodyLarge
                          : AppTextStyles.bodyMedium,
                    ),
                  ),
                ),
              ],
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNumberField(
    String label,
    double? value,
    ValueChanged<double?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: value?.toString() ?? "",
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: "Any",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
          onChanged: (val) => onChanged(double.tryParse(val)),
        ),
      ],
    );
  }

  Widget _buildIntField(
    String label,
    int? value,
    ValueChanged<int?> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: value?.toString() ?? "",
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: "Any",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
          ),
          onChanged: (val) => onChanged(int.tryParse(val)),
        ),
      ],
    );
  }
}
