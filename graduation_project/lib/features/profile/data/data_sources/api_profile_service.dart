import 'dart:convert';

import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/data/data_sources/profile_service.dart';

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
      print("data saved");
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
        print("data retrieved");
        return ProfileModel.fromJson(jsonDecode(response));
      } else {
        print("no data retrieved");
        throw ServerFailure(errorMessage: "No user data found");
      }
    });
  }
}
