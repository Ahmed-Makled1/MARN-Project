abstract class ProfileSettingsEntity {
  // Basic Info
  final String id;
  final String email;
  final String? phoneNumber;
  final String firstName;
  final String lastName;
  final String? dateOfBirth;
  final String language;
  final String? profileImage;
  final String gender;
  final String country;
  final String? bio;

  // Verification Info
  final String? frontIdPhoto;
  final String? backIdPhoto;
  final String? arabicAddress;
  final String? arabicFullName;
  final String? nationalIDNumber;

  // Roommate Preferences
  final bool roommatePreferencesEnabled;
  final bool? smoking;
  final bool? pets;
  final String? sleepSchedule;
  final String? educationLevel;
  final String? fieldOfStudy;
  final int? noiseTolerance;
  final String? guestsFrequency;
  final String? workSchedule;
  final String? sharingLevel;
  final num? budgetRangeMin;
  final num? budgetRangeMax;

  ProfileSettingsEntity({
    required this.id,
    required this.email,
    required this.phoneNumber,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.language,
    required this.profileImage,
    required this.gender,
    required this.country,
    required this.bio,
    required this.frontIdPhoto,
    required this.backIdPhoto,
    required this.arabicAddress,
    required this.arabicFullName,
    required this.nationalIDNumber,
    required this.roommatePreferencesEnabled,
    required this.smoking,
    required this.pets,
    required this.sleepSchedule,
    required this.educationLevel,
    required this.fieldOfStudy,
    required this.noiseTolerance,
    required this.guestsFrequency,
    required this.workSchedule,
    required this.sharingLevel,
    required this.budgetRangeMin,
    required this.budgetRangeMax,
  });
}
