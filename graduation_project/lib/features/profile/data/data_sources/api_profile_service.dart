import 'dart:convert';
import 'dart:io';

import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/data/data_sources/profile_service.dart';
import 'package:MARN/features/profile/data/model/profile_settings_model.dart';
import 'package:dio/dio.dart';

class ApiProfileService implements ProfileService {
  final ApiService apiService;
  late ProfileModel user;
  ApiProfileService({required this.apiService});

  @override
  Future<ProfileModel> getMyProfile() {
    return handleRequest(() async {
      var response = await apiService.get(endPoint: ApiEndPoints.profile);
      user = ProfileModel.fromJson(response.data);
      await SharedPreferencesHelper.setString(
        LocalStorageVariables.user,
        jsonEncode(response.data),
      );
      if (response.statusCode == 200) {
        return user;
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<ProfileModel> getMyProfileFromLocalStorage() {
    return handleRequest(() async {
      var response = SharedPreferencesHelper.getString(
        LocalStorageVariables.user,
      );
      if (response != null) {
        return ProfileModel.fromJson(jsonDecode(response));
      } else {
        throw ServerFailure(errorMessage: "No user data found");
      }
    });
  }

  @override
  Future<String> changePassword({
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirmation,
  }) {
    return handleRequest(() async {
      var user = await getMyProfileFromLocalStorage();
      var response = await apiService.put(
        endPoint: ApiEndPoints.profileChangePassword,
        body: {
          'id': user.id,
          'currentPassword': currentPassword,
          'newPassword': newPassword,
          'confirmNewPassword': newPasswordConfirmation,
        },
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<String> toggleTwoFactorAuth({required String password}) {
    return handleRequest(() async {
      var response = await apiService.put(
        endPoint: ApiEndPoints.profileToggle2FA,
        body: {'password': password},
      );
      if (response.statusCode == 200) {
        SharedPreferencesHelper.setBool(
          LocalStorageVariables.requiresTwoFactor,
          response.data['data'],
        );
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<ProfileSettingsModel> getProfileSettingsInfo() {
    return handleRequest(() async {
      var response = await apiService.get(
        endPoint: ApiEndPoints.profileEditProfile,
      );
      if (response.statusCode == 200) {
        await SharedPreferencesHelper.setString(
          LocalStorageVariables.profileSettings,
          jsonEncode(response.data["data"]),
        );
        return ProfileSettingsModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<ProfileSettingsModel> getProfileSettingsInfoFromLocalStorage() {
    return handleRequest(() async {
      var response = SharedPreferencesHelper.getString(
        LocalStorageVariables.profileSettings,
      );
      if (response != null) {
        return ProfileSettingsModel.fromJson(jsonDecode(response));
      } else {
        throw ServerFailure(errorMessage: "No profile settings data found");
      }
    });
  }

  @override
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
  }) {
    return handleRequest(() async {
      FormData formData = FormData.fromMap({
        "Id": user.id,
        "FirstName": firstName,
        "LastName": lastName,
        "PhoneNumber": phoneNumber,
        "DateOfBirth": dateOfBirth?.toIso8601String().split("T").first,
        "Gender": gender,
        "Language": language,
        "Country": country,
        "Bio": bio,

        if (profileImage != null)
          "ProfileImage": await MultipartFile.fromFile(
            profileImage.path,
            filename: profileImage.path.split('/').last,
          ),
      });
      var response = await apiService.put(
        endPoint: ApiEndPoints.profileEditProfileBasic,
        body: formData,
        headers: {"Content-Type": "multipart/form-data"},
      );

      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
  Future<String> editIdentityProfile({
    required File frontIdImage,
    required File backIdImage,
    required String nationalIDNumber,
    required String arabicFullName,
    required String arabicAddress,
  }) {
    return handleRequest(() async {
      FormData formData = FormData.fromMap({
        "Id": user.id,
        "NationalIDNumber": nationalIDNumber,
        "ArabicFullName": arabicFullName,
        "ArabicAddress": arabicAddress,
        "FrontIdPhoto": await MultipartFile.fromFile(
          frontIdImage.path,
          filename: frontIdImage.path.split('/').last,
        ),
        "BackIdPhoto": await MultipartFile.fromFile(
          backIdImage.path,
          filename: backIdImage.path.split('/').last,
        ),
      });
      var response = await apiService.put(
        endPoint: ApiEndPoints.profileEditProfileLegal,
        body: formData,
        headers: {"Content-Type": "multipart/form-data"},
      );

      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }

  @override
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
  }) {
    return handleRequest(() async {
      print("============= put roommate preferences=============");
      print('educationLevel: $educationLevel');
      print('fieldOfStudy: $fieldOfStudy');
      print('guestsFrequency: $guestsFrequency');
      print('sleepSchedule: $sleepSchedule');
      print('sharingLevel: $sharingLevel');
      print('workSchedule: $workSchedule');
      print('budgetRangeMax: $budgetRangeMax');
      print('budgetRangeMin: $budgetRangeMin');
      print('noiseTolerance: $noiseTolerance');
      print('pets: $pets');
      print('smoking: $smoking');
      print('roommatePreferencesEnabled: $roommatePreferencesEnabled');
      print("==================================================");
      var response = await apiService.put(
        endPoint: ApiEndPoints.profileEditProfileRoommatePreferences,
        body: {
          "userId": user.id,
          "RoommatePreferencesEnabled": roommatePreferencesEnabled,
          "smoking": smoking,
          "pets": pets,
          "sleepSchedule": sleepSchedule,
          "educationLevel": educationLevel,
          "fieldOfStudy": fieldOfStudy,
          "noiseTolerance": noiseTolerance,
          "guestsFrequency": guestsFrequency,
          "workSchedule": workSchedule,
          "sharingLevel": sharingLevel,
          "budgetRangeMin": budgetRangeMin,
          "budgetRangeMax": budgetRangeMax,
        },
      );
      if (response.statusCode == 200) {
        return response.data['message'];
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }
}
