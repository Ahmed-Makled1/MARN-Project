import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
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
      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    });
  }
}
