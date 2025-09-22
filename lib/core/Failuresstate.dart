import 'package:dio/dio.dart';

abstract class Failuresstate {
  String errorMessage;
  Failuresstate(this.errorMessage);
}

class servicefailer extends Failuresstate {
  servicefailer(super.errorMessage);
  factory servicefailer.fromjson(DioException dioerror) {
    switch (dioerror.type) {
      case DioExceptionType.connectionTimeout:
        return servicefailer('Connection Timeout with ApiServer');
      case DioExceptionType.sendTimeout:
        return servicefailer('Send Timeout with ApiServer');
      case DioExceptionType.receiveTimeout:
        return servicefailer('Receive Timeout with ApiServer');
      case DioExceptionType.badCertificate:
        return servicefailer('Bad Certificate');
      case DioExceptionType.badResponse:
        return servicefailer.fromerrorstate(
          dioerror.response?.statusCode ?? 0,
          dioerror.response?.data,
        );
      case DioExceptionType.cancel:
        return servicefailer('Request was cancelled');
      case DioExceptionType.connectionError:
        return servicefailer('Connection Error, please check your internet');
      case DioExceptionType.unknown:
        return servicefailer('Unexpected error, please try again');
    }
  }

  factory servicefailer.fromerrorstate(int statuscode, dynamic response) {
    if (statuscode == 400 || statuscode == 401 || statuscode == 403) {
      return servicefailer(response['error']['message']);
    } else if (statuscode == 404) {
      return servicefailer("Requset Not found, Please try again");
    } else if (statuscode == 500) {
      return servicefailer("There was error in Server, Please try later!");
    } else {
      return servicefailer("Oops! There was an error, Please try again");
    }
  }
}
