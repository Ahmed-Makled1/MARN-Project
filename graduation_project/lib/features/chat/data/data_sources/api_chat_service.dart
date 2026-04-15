import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/core/services/api_service.dart';
import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/utilities/api_endpoints.dart';
import 'package:MARN/features/auth/data/data_sources/api_auth_service.dart';
import 'package:MARN/features/chat/data/data_sources/chat_service.dart';
import 'package:MARN/features/chat/data/models/chat_user_model.dart';
import 'package:dio/dio.dart';

class ApiChatService implements ChatService {
  final ApiService apiService;
  ApiChatService({required this.apiService});

  @override
  Future<List<UserChatModel>> getUsers() {
    // TODO: implement getUsers
    throw UnimplementedError();
  }

  @override
  Future<List<UserChatModel>> searchUsers(String query) async {
    try {
      var response = await apiService.get(
        endPoint: ApiEndPoints.chatSearch,
        queryParameters: {"q": query},
      );
      if (response.statusCode == 200) {
        List<UserChatModel> users = (response.data["data"] as List<dynamic>)
            .map((e) => UserChatModel.fromJson(e))
            .toList();
        return users;
      } else if (response.statusCode == 401) {
        getIt<ApiAuthService>().logout();
        throw ServerFailure(
          errMessage: "Unauthorized access please login again",
        );
      } else if (response.statusCode == 400) {
        throw ServerFailure(errMessage: "Query is empty");
      } else {
        throw ServerFailure.fromResponse(response.statusCode!, response.data);
      }
    } on ServerFailure catch (e) {
      throw ServerFailure(errMessage: e.toString(), errors: e.errors);
    } on DioException catch (e) {
      throw ServerFailure.fromDioException(e);
    } catch (e) {
      throw ServerFailure(errMessage: e.toString());
    }
  }

  @override
  Future<void> handelFCMToken() {
    // TODO: implement handelFCMToken
    throw UnimplementedError();
  }
}
