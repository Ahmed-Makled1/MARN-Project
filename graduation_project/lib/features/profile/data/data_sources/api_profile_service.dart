import 'dart:convert';

import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/data/data_sources/profile_service.dart';
import 'package:MARN/features/profile/data/model/profile_settings_model.dart';

class ApiProfileService implements ProfileService {
  final ApiService apiService;

  ApiProfileService({required this.apiService});

  @override
  Future<ProfileModel> getMyProfile() {
    return handleRequest(() async {
      var response = await apiService.get(endPoint: ApiEndPoints.profile);
      await SharedPreferencesHelper.setString(
        LocalStorageVariables.user,
        jsonEncode(response.data),
      );
      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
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
}
