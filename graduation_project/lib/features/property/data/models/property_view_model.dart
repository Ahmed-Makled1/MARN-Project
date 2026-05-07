import 'dart:io';
import 'package:MARN/features/property/domain/entities/property_view.dart';
part 'property_view_submodels.dart';

class PropertyViewModel extends PropertyViewEntity {
  PropertyViewModel({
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
    required super.proofOfOwnership,
    required super.latitude,
    required super.longitude,
    required super.primaryImage,
    required super.viewsCount,
    required super.price,
    required super.isActive,
    required super.availability,
    required super.createdAt,
    required super.isSaved,
    required super.averageRating,
    required super.ratingsCount,
    required super.commentsCount,
    required super.currentUserRating,
    required super.media,
    required super.rules,
    required super.amenities,
    required super.comments,
    required super.bookingRequests,
    required super.renters,
    required super.owner,
    required super.ownerExtras,
  });

  factory PropertyViewModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      isShared: json['isShared'] ?? false,
      maxOccupants: json['maxOccupants'] ?? 0,
      bedrooms: json['bedrooms'] ?? 0,
      beds: json['beds'] ?? 0,
      bathrooms: json['bathrooms'] ?? 0,
      rentalUnit: json['rentalUnit'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      zipCode: json['zipCode'] ?? '',
      squareMeters: json['squareMeters'] ?? 0,
      proofOfOwnership: File(json['proofOfOwnership'] ?? ''),
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      primaryImage: File(json['primaryImage'] ?? ''),
      viewsCount: json['viewsCount'] ?? 0,
      price: json['price'] ?? 0,
      isActive: json['isActive'] ?? false,
      availability: json['availability'] ?? false,
      createdAt: json['createdAt'] ?? '',
      isSaved: json['isSaved'] ?? false,
      averageRating: json['averageRating'] ?? 0.0,
      ratingsCount: json['ratingsCount'] ?? 0,
      commentsCount: json['commentsCount'] ?? 0,
      currentUserRating: json['currentUserRating'] ?? 0,
      media: (json['media'] as List?)
              ?.map((e) => PropertyViewMediaModel.fromJson(e))
              .toList() ??
          [],
      rules: (json['rules'] as List?)
              ?.map((e) => PropertyViewRuleModel.fromJson(e))
              .toList() ??
          [],
      amenities: (json['amenities'] as List?)
              ?.map((e) => PropertyViewAmenityModel.fromJson(e))
              .toList() ??
          [],
      comments: json['comments'] ?? [],
      bookingRequests: json['bookingRequests'] ?? [],
      renters: json['renters'] ?? [],
      owner: PropertyViewOwnerModel.fromJson(json['owner'] ?? {}),
      ownerExtras: json['ownerExtras'] != null
          ? PropertyViewOwnerExtrasModel.fromJson(json['ownerExtras'])
          : null,
    );
  }
}
