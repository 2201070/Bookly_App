import 'package:dio/dio.dart';

class Apirequest {
  String _url = 'https://www.googleapis.com/books/v1/';
  final Dio _dio;
  Apirequest(this._dio);
  Future<Map<String, dynamic>> request({required String q}) async {
    final response = await _dio.get('$_url$q');
    return response.data;
  }
}
