import 'package:dio/dio.dart';

class Failure {
  final String errMessage;
  final List<dynamic> errors;
  final String? action;
  Failure({required this.errMessage, this.errors = const [], this.action});
}

class ServerFailure extends Failure {
  ServerFailure({required super.errMessage, super.errors, super.action});

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errMessage: 'Connection time out with api');
      case DioExceptionType.sendTimeout:
        return ServerFailure(errMessage: 'Send message fail with api');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(errMessage: 'Receive message fail with api');
      case DioExceptionType.badCertificate:
        return ServerFailure(errMessage: 'Bad certificate received');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response!.statusCode!,
          dioException.response!.data,
        );
      case DioExceptionType.cancel:
        return ServerFailure(
          errMessage: 'the request was cancelled ,please try again!',
        );
      case DioExceptionType.connectionError:
        return ServerFailure(
          errMessage: 'the internet connection fail,please try again!',
        );
      case DioExceptionType.unknown:
        return ServerFailure(errMessage: 'Unexpected error ,please try again!');
    }
  }

  factory ServerFailure.fromResponse(
    int statusCode,
    Map<String, dynamic> responseData,
  ) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(
        errMessage:
            responseData['message'] ?? 'Unexpected error ,please try again!',
        errors: responseData['errors'] is List ? responseData['errors'] : [],
        action: responseData['action'],
      );
    } else if (statusCode == 404) {
      return ServerFailure(
        errMessage: 'You request not found,please try later!',
        errors: responseData['errors'] is List ? responseData['errors'] : [],
        action: responseData['action'],
      );
    } else if (statusCode == 500) {
      return ServerFailure(
        errMessage: 'the Server has an error ,please try later!',
        errors: responseData['errors'] is List ? responseData['errors'] : [],
        action: responseData['action'],
      );
    } else {
      return ServerFailure(
        errMessage: 'Unexpected error ,please try again!',
        errors: responseData['errors'] is List ? responseData['errors'] : [],
        action: responseData['action'],
      );
    }
  }
}
