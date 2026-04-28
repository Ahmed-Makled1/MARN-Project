import 'package:MARN/features/profile/domain/entities/profile_settings_entity.dart';

class ProfileSettingsModel extends ProfileSettingsEntity {
  ProfileSettingsModel({
    required super.id,
    required super.email,
    required super.phoneNumber,
    required super.firstName,
    required super.lastName,
    required super.dateOfBirth,
    required super.language,
    required super.profileImage,
    required super.gender,
    required super.country,
    required super.bio,
    required super.frontIdPhoto,
    required super.backIdPhoto,
    required super.arabicAddress,
    required super.arabicFullName,
    required super.nationalIDNumber,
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

  factory ProfileSettingsModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    print("----------------------profile settings-------------------");
    print(data);
    print("---------------------------------------------------------");
    return ProfileSettingsModel(
      id: data['id'],
      email: data['email'],
      phoneNumber: data['phoneNumber'],
      firstName: data['firstName'],
      lastName: data['lastName'],
      dateOfBirth: data['dateOfBirth'],
      language: data['language'],
      profileImage: data['profileImage'],
      gender: data['gender'],
      country: data['country'],
      bio: data['bio'],
      frontIdPhoto: data['frontIdPhoto'],
      backIdPhoto: data['backIdPhoto'],
      arabicAddress: data['arabicAddress'],
      arabicFullName: data['arabicFullName'],
      nationalIDNumber: data['nationalIDNumber'],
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
