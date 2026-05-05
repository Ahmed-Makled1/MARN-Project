import 'dart:io';

import 'package:MARN/core/utilities/app_images.dart';
import 'package:MARN/features/property/domain/entities/property_add_edit_entity.dart';

class PropertyAddEditModel extends PropertyAddEditEntity {
  PropertyAddEditModel({
    required super.title,
    required super.description,
    required super.type,
    required super.isShared,
    required super.maxOccupants,
    required super.bedrooms,
    required super.beds,
    required super.bathrooms,
    required super.price,
    required super.rentalUnit,
    required super.address,
    required super.city,
    required super.state,
    required super.zipCode,
    required super.squareMeters,
    required super.proofOfOwnership,
    required super.latitude,
    required super.longitude,
    required super.primaryImage,
    super.mediaFiles,
    super.amenities,
    super.rules,
  });

  factory PropertyAddEditModel.empty() => PropertyAddEditModel(
    title: "",
    description: "",
    type: "",
    isShared: false,
    maxOccupants: 1,
    bedrooms: 1,
    beds: 1,
    bathrooms: 1,
    price: 0,
    rentalUnit: "",
    address: "",
    city: "",
    state: "",
    zipCode: "",
    squareMeters: 0,
    proofOfOwnership: File(Assets.imagesNoImage),
    latitude: 0,
    longitude: 0,
    primaryImage: File(Assets.imagesNoImage),
  );
}
