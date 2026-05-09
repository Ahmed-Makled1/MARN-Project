import 'dart:io';
import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/data/model/profile_settings_model.dart';

abstract class ProfileService {
  Future<ProfileModel> getMyProfile();

  Future<ProfileModel> getMyProfileFromLocalStorage();

  Future<ProfileModel> getUserProfile({required String userId});

  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  });

  Future<String> toggleTwoFactorAuth({required String password});

  Future<ProfileSettingsModel> getProfileSettingsInfo();

  Future<ProfileSettingsModel> getProfileSettingsInfoFromLocalStorage();

  Future<String> editBasicProfile({
    required String firstName,
    required String lastName,
    required String? phoneNumber,
    required DateTime? dateOfBirth,
    required String gender,
    required String language,
    required String country,
    required String? bio,
    required File? profileImage,
  });

  Future<String> editIdentityProfile({
    required File frontIdImage,
    required File backIdImage,
    required String nationalIDNumber,
    required String arabicFullName,
    required String arabicAddress,
  });

  Future<String> editProfileRoommatePreferences({
    required bool roommatePreferencesEnabled,
    required bool? smoking,
    required bool? pets,
    required String? sleepSchedule,
    required String? educationLevel,
    required String? fieldOfStudy,
    required int? noiseTolerance,
    required String? guestsFrequency,
    required String? workSchedule,
    required String? sharingLevel,
    required num? budgetRangeMin,
    required num? budgetRangeMax,
  });
}
