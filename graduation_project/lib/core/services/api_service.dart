import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/utilities/api_keys.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  final String _baseUrl = ApiKeys.apiBaseUrl;

  Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    Map<String, String> headers = {};
    final String? token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    if (options != null && options.headers != null) {
      headers.addAll(
        options.headers!.map((key, value) => MapEntry(key, value.toString())),
      );
    }
    var response = await _dio.get(
      '$_baseUrl$endPoint',
      options: (options ?? Options()).copyWith(headers: headers),
      queryParameters: queryParameters,
    );
    return response;
  }

  Future<Response> post({
    required String endPoint,
    dynamic body,
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    headers ??= {};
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
      queryParameters: queryParameters,
    );

    return response;
  }

  Future<Response> put({
    required String endPoint,
    dynamic body,
    Map<String, String>? headers,
  }) async {
    final token = SharedPreferencesHelper.getString(
      LocalStorageVariables.token,
    );

    final allHeaders = {
      if (token != null) 'Authorization': 'Bearer $token',
      ...?headers,
    };

    return await _dio.put(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: allHeaders),
    );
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
