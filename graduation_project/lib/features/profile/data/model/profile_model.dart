import 'package:MARN/core/widgets/buildImage_url.dart';
import 'package:MARN/features/profile/domain/entities/profile_entity.dart';
import 'package:MARN/features/property/data/models/viewer_property_card_model.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.profileImage,
    required super.accountStatus,
    required super.dateOfBirth,
    required super.gender,
    required super.country,
    required super.memberSince,
    required super.bio,
    required super.isOwner,
    required super.averageRating,
    required super.ratingsCount,
    required super.ownedPropertiesCount,
    required super.ownedProperties,
    required super.roommatePreferencesEnabled,
    required super.smoking,
    required super.pets,
    required super.sleepSchedule,
    required super.educationLevel,
    required super.fieldOfStudy,
    required super.noiseTolerance,
    required super.guestsFrequency,
    required super.workSchedule,
    required super.sharingLevel,
    required super.budgetRangeMin,
    required super.budgetRangeMax,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return ProfileModel(
      id: data['id'],
      fullName: data['fullName'],
      email: data['email'],
      profileImage: buildImageUrl(data['profileImage']),
      accountStatus: data['accountStatus'],
      dateOfBirth: data['dateOfBirth'],
      gender: data['gender'],
      country: data['country'],
      memberSince: data['memberSince'],
      bio: data['bio'],
      isOwner: data['isOwner'],
      averageRating: data['averageRating'],
      ratingsCount: data['ratingsCount'],
      ownedPropertiesCount: data['ownedPropertiesCount'],
      ownedProperties: data['ownedProperties'] != null
          ? (data['ownedProperties'] as List)
                .map((e) => ViewerPropertyCardModel.fromJson(e))
                .toList()
          : [],
      roommatePreferencesEnabled: data['roommatePreferencesEnabled'],
      smoking: data['smoking'],
      pets: data['pets'],
      sleepSchedule: data['sleepSchedule'],
      educationLevel: data['educationLevel'],
      fieldOfStudy: data['fieldOfStudy'],
      noiseTolerance: data['noiseTolerance'],
      guestsFrequency: data['guestsFrequency'],
      workSchedule: data['workSchedule'],
      sharingLevel: data['sharingLevel'],
      budgetRangeMin: data['budgetRangeMin'],
      budgetRangeMax: data['budgetRangeMax'],
    );
  }
}
