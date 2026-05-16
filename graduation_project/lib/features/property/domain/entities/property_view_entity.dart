import 'package:MARN/core/enums/all_enums.dart';
import 'package:MARN/features/property/domain/entities/property_sub_entities.dart';

abstract class PropertyViewEntity {
  int id;
  String title;
  String description;
  PropertyType type;
  int maxOccupants;
  bool isShared;
  int bedrooms;
  int beds;
  int bathrooms;
  num squareMeters;
  int viewsCount;
  num price;
  RentalUnit rentalUnit;
  String address;
  String city;
  String state;
  String zipCode;
  num latitude;
  num longitude;
  bool isActive;
  bool availability;
  DateTime createdAt;
  bool isSaved;

  num averageRating;// TODO: check this again when Rating is done
  int ratingsCount;// TODO: check this again when Rating is done
  int commentsCount;// TODO: check this again when Rating is done
  int? currentUserRating;// TODO: check this again when Rating is done

  List<PropertyAmenityItemEntity> amenities;
  List<PropertyRuleItemEntity> rules;
  List<PropertyMediaItemEntity> media;
  List<PropertyCommentDetailsEntity> comments; // TODO: check this again when Rating is done
  List<PropertyBookingRequestEntity> currentUserBookingRequests;
  List<ActiveRenterEntity> activeRenters; // TODO: check this again when Contracts is done

  PropertyHostedByEntity hostedBy;
  OwnerPropertyExtrasEntity? ownerExtras;
  bool isPersonal;

  PropertyViewEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.maxOccupants,
    required this.isShared,
    required this.bedrooms,
    required this.beds,
    required this.bathrooms,
    required this.squareMeters,
    required this.viewsCount,
    required this.price,
    required this.rentalUnit,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.latitude,
    required this.longitude,
    required this.isActive,
    required this.availability,
    required this.createdAt,
    required this.isSaved,
    required this.averageRating,
    required this.ratingsCount,
    required this.commentsCount,
    this.currentUserRating,
    required this.amenities,
    required this.rules,
    required this.media,
    required this.comments,
    required this.currentUserBookingRequests,
    required this.activeRenters,
    required this.hostedBy,
    this.ownerExtras,
    required this.isPersonal,
  });
}
