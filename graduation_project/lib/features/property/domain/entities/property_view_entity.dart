import 'dart:io';
import 'package:MARN/features/property/domain/entities/property_sub_entities.dart';

abstract class PropertyViewEntity {
  int id;
  String title;
  String description;
  String type;
  bool isShared;
  int maxOccupants;
  int bedrooms;
  int beds;
  int bathrooms;
  String rentalUnit;
  String address;
  String city;
  String state;
  String zipCode;
  num squareMeters;
  File proofOfOwnership;
  num latitude;
  num longitude;
  int viewsCount;
  num price;
  bool isActive;
  bool availability;
  String createdAt;
  bool isSaved;
  num averageRating;
  int ratingsCount;
  int commentsCount;
  int currentUserRating;

  List<PropertyViewMediaEntity> media;
  List<PropertyViewRuleEntity> rules;
  List<PropertyViewAmenityEntity> amenities;
  // List<PropertyViewCommentEntity> comments;
  List comments;
  // List<PropertyViewBookingRequestEntity> bookingRequests;
  List bookingRequests;
  // List<PropertyViewRenterEntity> renters;
  List renters;
  PropertyViewOwnerEntity owner;
  PropertyViewOwnerExtrasEntity? ownerExtras;
  bool isPersonal;

  PropertyViewEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.isShared,
    required this.maxOccupants,
    required this.bedrooms,
    required this.beds,
    required this.bathrooms,
    required this.rentalUnit,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.squareMeters,
    required this.proofOfOwnership,
    required this.latitude,
    required this.longitude,
    required this.viewsCount,
    required this.price,
    required this.isActive,
    required this.availability,
    required this.createdAt,
    required this.isSaved,
    required this.averageRating,
    required this.ratingsCount,
    required this.commentsCount,
    required this.currentUserRating,
    required this.media,
    required this.rules,
    required this.amenities,
    required this.comments,
    required this.bookingRequests,
    required this.renters,
    required this.owner,
    required this.ownerExtras,
    required this.isPersonal,
  });
}
