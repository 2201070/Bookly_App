import 'package:bookly_app/Features/data/model/repo/homerepocode.dart';
import 'package:bookly_app/core/Apirequest.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getit = GetIt.instance;

void setup() {
  getit.registerSingleton<Apirequest>(Apirequest(Dio()));
  getit.registerSingleton<homerepocode>(homerepocode(getit.get<Apirequest>()));
}
