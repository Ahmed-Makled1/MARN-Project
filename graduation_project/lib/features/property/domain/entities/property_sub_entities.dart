abstract class PropertyViewMediaEntity {
  int id;
  String path;
  PropertyViewMediaEntity({
    required this.id,
    required this.path,
  });
}

abstract class PropertyViewRuleEntity {
  int id;
  String text;
  PropertyViewRuleEntity({required this.id, required this.text});
}

abstract class PropertyViewAmenityEntity {
  int id;
  String amenity;
  PropertyViewAmenityEntity({required this.id, required this.amenity});
}

abstract class PropertyViewCommentEntity {
  int id;
  String text;
  String createdAt;
  PropertyViewCommentUserEntity user;
  PropertyViewCommentEntity({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.user,
  });
}

abstract class PropertyViewCommentUserEntity {
  int id;
  String fullName;
  String profileImage;
  bool isVerified;
  num averageRating;
  int propertiesCount;
  String bio;
  PropertyViewCommentUserEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.isVerified,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}

abstract class PropertyViewBookingRequestUserEntity {
  int id;
  String fullName;
  String profileImage;
  bool isVerified;
  num averageRating;
  int propertiesCount;
  String bio;
  PropertyViewBookingRequestUserEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.isVerified,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}

abstract class PropertyViewRenterEntity {
  int id;
  String fullName;
  String profileImage;
  bool isVerified;
  num averageRating;
  int propertiesCount;
  String bio;
  PropertyViewRenterEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.isVerified,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}

abstract class PropertyViewOwnerEntity {
  String id;
  String fullName;
  String? profileImage;
  num averageRating;
  int propertiesCount;
  String? bio;
  PropertyViewOwnerEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}

abstract class PropertyViewOwnerExtrasEntity {
  String propertyStatus;
  List<PropertyViewOwnerContractEntity> contractsHistory;
  List<PropertyViewOwnerBookingRequestEntity> pendingBookingRequests;
  PropertyViewOwnerExtrasEntity({
    required this.propertyStatus,
    required this.contractsHistory,
    required this.pendingBookingRequests,
  });
}

abstract class PropertyViewOwnerContractEntity {
  int id;
  String status;
  String createdAt;
  PropertyViewOwnerContractUserEntity user;
  PropertyViewOwnerContractEntity({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.user,
  });
}

abstract class PropertyViewOwnerContractUserEntity {
  int id;
  String fullName;
  String profileImage;
  bool isVerified;
  num averageRating;
  int propertiesCount;
  String bio;
  PropertyViewOwnerContractUserEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.isVerified,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}

abstract class PropertyViewOwnerBookingRequestEntity {
  int id;
  String startDate;
  String endDate;
  String renterId;
  String renterName;
  String? renterProfileImage;
  PropertyViewOwnerBookingRequestEntity({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.renterId,
    required this.renterName,
    required this.renterProfileImage,
  });
}

abstract class PropertyViewOwnerBookingRequestUserEntity {
  int id;
  String fullName;
  String profileImage;
  bool isVerified;
  num averageRating;
  int propertiesCount;
  String bio;
  PropertyViewOwnerBookingRequestUserEntity({
    required this.id,
    required this.fullName,
    required this.profileImage,
    required this.isVerified,
    required this.averageRating,
    required this.propertiesCount,
    required this.bio,
  });
}
