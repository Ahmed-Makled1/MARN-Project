import 'package:MARN/features/property/data/models/property_sub_models.dart';
import 'package:MARN/features/property/domain/entities/property_edit_entity.dart';

class PropertyEditModel extends PropertyEditEntity {
  PropertyEditModel({
    required super.id,
    required super.title,
    required super.description,
    required super.type,
    required super.isShared,
    required super.maxOccupants,
    required super.bedrooms,
    required super.beds,
    required super.bathrooms,
    required super.rentalUnit,
    required super.address,
    required super.city,
    required super.state,
    required super.zipCode,
    required super.squareMeters,
    required super.latitude,
    required super.longitude,
    required super.price,
    super.primaryImageUrl,
    super.proofOfOwnershipUrl,
    super.media,
    super.rules,
    super.amenities,
    super.removedMediaIds,
    super.newPrimaryImage,
    super.addedMediaFiles,
    super.removedRuleIds,
    super.newProofOfOwnership,
    super.addedRuleTexts,
    super.removedAmenityIds,
    super.addedAmenityNames,
  });

  factory PropertyEditModel.fromJson(Map<String, dynamic> json) {
    return PropertyEditModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      type: json['type'],
      isShared: json['isShared'],
      maxOccupants: json['maxOccupants'],
      bedrooms: json['bedrooms'],
      beds: json['beds'],
      bathrooms: json['bathrooms'],
      rentalUnit: json['rentalUnit'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      zipCode: json['zipCode'],
      squareMeters: json['squareMeters'],
      proofOfOwnershipUrl:
          json['proofOfOwnershipUrl'] ??
          "/images/properties/e75fe984-5a21-4c17-ad09-0a7b628270e0.jpg",
      latitude: json['latitude'],
      longitude: json['longitude'],
      price: json['price'],
      primaryImageUrl:
          json['primaryImageUrl'] ??
          "/images/properties/e75fe984-5a21-4c17-ad09-0a7b628270e0.jpg",
      media: json['media'] != null
          ? (json['media'] as List<dynamic>)
                .map(
                  (e) => PropertyViewMediaModel.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList()
          : null,
      rules: json['rules'] != null
          ? (json['rules'] as List<dynamic>)
                .map(
                  (e) =>
                      PropertyViewRuleModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : null,
      amenities: json['amenities'] != null
          ? (json['amenities'] as List<dynamic>)
                .map(
                  (e) => PropertyViewAmenityModel.fromJson(
                    e as Map<String, dynamic>,
                  ),
                )
                .toList()
          : null,
    );
  }
}
