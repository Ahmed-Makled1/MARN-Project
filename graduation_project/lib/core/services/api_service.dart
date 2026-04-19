import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_keys.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  final String _baseUrl = ApiKeys.baseUrl;

  Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    print('endPoint: $_baseUrl$endPoint');
    print("queryParameters: $queryParameters");
    print("headers: $headers");

    var response = await _dio.get(
      '$_baseUrl$endPoint',
      options: Options(headers: headers),
      queryParameters: queryParameters,
    );
    print("response: ${response.data}");
    print("response status code: ${response.statusCode}");
    return response;
  }

  Future<Response> post({
    required String endPoint,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.post(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response;
  }

  Future<Response> put({
    required String endPoint,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.put(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response;
  }

  Future<Response> patch({
    required String endPoint,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.patch(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response;
  }

  Future<Response> delete({
    required String endPoint,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.delete(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response;
  }
}
