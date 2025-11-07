import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;

  Dio get dio => _dio;

  ApiService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: 'https://staging.chamberofsecrets.8club.co/v1',
          connectTimeout: const Duration(seconds: 5),
          receiveTimeout: const Duration(seconds: 3),
        ),
      ) {
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }
}
