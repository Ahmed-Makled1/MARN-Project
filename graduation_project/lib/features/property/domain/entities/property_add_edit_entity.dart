import 'dart:io';

abstract class PropertyAddEditEntity {
  String? title;
  String? description;
  String? type;
  bool? isShared;
  int? maxOccupants;
  int? bedrooms;
  int? beds;
  int? bathrooms;
  num? price;
  String? rentalUnit;
  String? address;
  String? city;
  String? state;
  String? zipCode;
  num? squareMeters;
  File? proofOfOwnership;
  num? latitude;
  num? longitude;
  File? primaryImage;

  List<File>? mediaFiles;
  List<String>? amenities;
  List<String>? rules;
  PropertyAddEditEntity({
    required this.title,
    required this.description,
    required this.type,
    required this.isShared,
    required this.maxOccupants,
    required this.bedrooms,
    required this.beds,
    required this.bathrooms,
    required this.price,
    required this.rentalUnit,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.squareMeters,
    required this.proofOfOwnership,
    required this.latitude,
    required this.longitude,
    required this.primaryImage,
    this.mediaFiles,
    this.amenities,
    this.rules,
  });
}
