import 'package:MARN/core/utilities/api_keys.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiService {
  final Dio _dio;
  ApiService(this._dio);

  final String _baseUrl = ApiKeys.baseUrl;

  Future<Response> get({
    required String endPoint,
    String? token,
    Map<String, dynamic>? queryParameters,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.get(
      '$_baseUrl$endPoint',
      options: Options(headers: headers),
      queryParameters: queryParameters,
    );
    return response;
  }

  Future<Response<dynamic>> post({
    required String endPoint,
    String? token,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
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

  Future<dynamic> put({
    required String endPoint,
    @required String? token,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.put(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response.data;
  }

  Future<dynamic> patch({
    required String endPoint,
    @required String? token,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.patch(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response.data;
  }

  Future<dynamic> delete({
    required String endPoint,
    @required String? token,
    Map<String, dynamic>? body,
  }) async {
    Map<String, String> headers = {};
    if (token != null) {
      headers.addAll({'Authorization': 'Bearer $token'});
    }
    var response = await _dio.delete(
      '$_baseUrl$endPoint',
      data: body,
      options: Options(headers: headers),
    );

    return response.data;
  }
}
