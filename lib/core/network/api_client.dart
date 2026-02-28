import 'package:dio/dio.dart';
import '../config/app_env.dart';


class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: AppEnv.instance.baseUrl,
        connectTimeout: const Duration(seconds: 15),
      ),
    );

    if (AppEnv.instance.enableLogs) {
      dio.interceptors.add(LogInterceptor());
    }
  }
}