import 'package:MARN/features/property/domain/entities/property_sub_entities.dart';

class PropertyViewMediaModel extends PropertyViewMediaEntity {
  PropertyViewMediaModel({
    required super.id,
    required super.path,
    required super.isPrimary,
  });

  factory PropertyViewMediaModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewMediaModel(
      id: json['id'] ?? 0,
      path: json['path'] ?? '',
      isPrimary: json['isPrimary'] ?? false,
    );
  }
}

class PropertyViewRuleModel extends PropertyViewRuleEntity {
  PropertyViewRuleModel({required super.id, required super.text});

  factory PropertyViewRuleModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewRuleModel(
      id: json['id'] ?? 0,
      text: json['text'] ?? '',
    );
  }
}

class PropertyViewAmenityModel extends PropertyViewAmenityEntity {
  PropertyViewAmenityModel({required super.id, required super.amenity});

  factory PropertyViewAmenityModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewAmenityModel(
      id: json['id'] ?? 0,
      amenity: json['amenity'] ?? '',
    );
  }
}

class PropertyViewCommentModel extends PropertyViewCommentEntity {
  PropertyViewCommentModel({
    required super.id,
    required super.text,
    required super.createdAt,
    required super.user,
  });

  factory PropertyViewCommentModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewCommentModel(
      id: json['id'] ?? 0,
      text: json['text'] ?? '',
      createdAt: json['createdAt'] ?? '',
      user: PropertyViewCommentUserModel.fromJson(json['user'] ?? {}),
    );
  }
}

class PropertyViewCommentUserModel extends PropertyViewCommentUserEntity {
  PropertyViewCommentUserModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.isVerified,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewCommentUserModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewCommentUserModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      isVerified: json['isVerified'] ?? false,
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'] ?? '',
    );
  }
}

class PropertyViewBookingRequestModel extends PropertyViewBookingRequestEntity {
  PropertyViewBookingRequestModel({
    required super.id,
    required super.status,
    required super.createdAt,
    required super.user,
  });

  factory PropertyViewBookingRequestModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewBookingRequestModel(
      id: json['id'] ?? 0,
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      user: PropertyViewBookingRequestUserModel.fromJson(json['user'] ?? {}),
    );
  }
}

class PropertyViewBookingRequestUserModel
    extends PropertyViewBookingRequestUserEntity {
  PropertyViewBookingRequestUserModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.isVerified,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewBookingRequestUserModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PropertyViewBookingRequestUserModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      isVerified: json['isVerified'] ?? false,
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'] ?? '',
    );
  }
}

class PropertyViewRenterModel extends PropertyViewRenterEntity {
  PropertyViewRenterModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.isVerified,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewRenterModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewRenterModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      isVerified: json['isVerified'] ?? false,
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'] ?? '',
    );
  }
}

class PropertyViewOwnerModel extends PropertyViewOwnerEntity {
  PropertyViewOwnerModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewOwnerModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewOwnerModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'],
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'],
    );
  }
}

class PropertyViewOwnerExtrasModel extends PropertyViewOwnerExtrasEntity {
  PropertyViewOwnerExtrasModel({
    required super.propertyStatus,
    required super.contractsHistory,
    required super.pendingBookingRequests,
  });

  factory PropertyViewOwnerExtrasModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewOwnerExtrasModel(
      propertyStatus: json['propertyStatus'] ?? '',
      contractsHistory: json['contractsHistory'] ?? [],
      pendingBookingRequests: json['pendingBookingRequests'] ?? [],
    );
  }
}

class PropertyViewOwnerContractModel extends PropertyViewOwnerContractEntity {
  PropertyViewOwnerContractModel({
    required super.id,
    required super.status,
    required super.createdAt,
    required super.user,
  });

  factory PropertyViewOwnerContractModel.fromJson(Map<String, dynamic> json) {
    return PropertyViewOwnerContractModel(
      id: json['id'] ?? 0,
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      user: PropertyViewOwnerContractUserModel.fromJson(json['user'] ?? {}),
    );
  }
}

class PropertyViewOwnerContractUserModel
    extends PropertyViewOwnerContractUserEntity {
  PropertyViewOwnerContractUserModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.isVerified,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewOwnerContractUserModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PropertyViewOwnerContractUserModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      isVerified: json['isVerified'] ?? false,
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'] ?? '',
    );
  }
}

class PropertyViewOwnerBookingRequestModel
    extends PropertyViewOwnerBookingRequestEntity {
  PropertyViewOwnerBookingRequestModel({
    required super.id,
    required super.status,
    required super.createdAt,
    required super.user,
  });

  factory PropertyViewOwnerBookingRequestModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PropertyViewOwnerBookingRequestModel(
      id: json['id'] ?? 0,
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      user: PropertyViewOwnerBookingRequestUserModel.fromJson(
        json['user'] ?? {},
      ),
    );
  }
}

class PropertyViewOwnerBookingRequestUserModel
    extends PropertyViewOwnerBookingRequestUserEntity {
  PropertyViewOwnerBookingRequestUserModel({
    required super.id,
    required super.fullName,
    required super.profileImage,
    required super.isVerified,
    required super.averageRating,
    required super.propertiesCount,
    required super.bio,
  });

  factory PropertyViewOwnerBookingRequestUserModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PropertyViewOwnerBookingRequestUserModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      profileImage: json['profileImage'] ?? '',
      isVerified: json['isVerified'] ?? false,
      averageRating: json['averageRating'] ?? 0,
      propertiesCount: json['propertiesCount'] ?? 0,
      bio: json['bio'] ?? '',
    );
  }
}
