import 'package:dio/dio.dart';

class Failur {
  final String errMassege;

  Failur({required this.errMassege});
}

class ServerFailure extends Failur {
  ServerFailure({required super.errMassege});

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errMassege: 'Connction time outTime with api');
      case DioExceptionType.sendTimeout:
        return ServerFailure(errMassege: 'Send messege fail with api');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(errMassege: 'Receive messege fail with api');
      case DioExceptionType.badCertificate:
        return ServerFailure(errMassege: 'Bad certificate received');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
            dioException.response!.statusCode!, dioException.response!.data);
      case DioExceptionType.cancel:
        return ServerFailure(
            errMassege: 'the reust was cancelled ,please try again!');
      case DioExceptionType.connectionError:
        return ServerFailure(
            errMassege: 'the internet connection fail,please try again!');
      case DioExceptionType.unknown:
        return ServerFailure(errMassege: 'Unexpected error ,please try again!');
    }
  }

  factory ServerFailure.fromResponse(
      int satatusCode, Map<String, dynamic> responsData) {
    if (satatusCode == 400 || satatusCode == 401 || satatusCode == 403) {
      return ServerFailure(errMassege: responsData['msg']);
    } else if (satatusCode == 404) {
      return ServerFailure(
          errMassege: 'You requst not found,please try later!');
    } else if (satatusCode == 500) {
      return ServerFailure(
          errMassege: 'the Server has an error ,please try later!');
    } else {
      return ServerFailure(errMassege: 'Unexpected error ,please try again!');
    }
  }
}


// class ServerFailure extends Failur {
//   ServerFailure({required super.errMassege});
//
//   factory ServerFailure.fromDioException(DioException dioException){
//
//
//     switch(dioException.type)
//     {
//
//       case DioExceptionType.connectionTimeout:
//         throw CustomException(message: 'CustomException');
//       case DioExceptionType.sendTimeout:
//         throw CustomException(message:'Send messege fail with api');
//       case DioExceptionType.receiveTimeout:
//         throw CustomException(message:'Receive messege fail with api');
//       case DioExceptionType.badCertificate:
//         throw CustomException(message:'Bad certificate received');
//       case DioExceptionType.badResponse:
//         return ServerFailure.fromResponse(
//             dioException.response!.statusCode !,
//             dioException.response!.data);
//       case DioExceptionType.cancel:
//         throw CustomException(message:'the reust was cancelled ,please try again!');
//       case DioExceptionType.connectionError:
//         throw CustomException(message:'the internet connection fail,please try again!');
//       case DioExceptionType.unknown:
//         throw CustomException(message:'Unexpected error ,please try again!');
//       default:
//         throw CustomException(message:'Oops ther was an error ,please try again!');
//     }
//   }
//
//
//   factory ServerFailure.fromResponse(int satatusCode,Map<String,dynamic> responsData)
//   {
//     if(satatusCode==400||satatusCode==401||satatusCode==403)
//     {
//       throw CustomException(message:responsData['error']['message']);
//     }else if(satatusCode==404)
//     {
//       throw CustomException(message:'You requst not found,please try later!');
//     }else if(satatusCode==500)
//     {
//       throw CustomException(message:'the Server has an error ,please try later!');
//     }
//     else {
//       throw CustomException(message:'Unexpected error ,please try again!');
//     }
//   }
//
//
//
//
// }