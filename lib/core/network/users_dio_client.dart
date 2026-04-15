import 'package:dio/dio.dart';

class UsersDioClinet {
  final Dio dio;

  UsersDioClinet()
      : dio = Dio(
          BaseOptions(
            baseUrl: "https://reqres.in/api",
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              "Content-Type": "application/json",
              "x-api-key":'pro_2a55df375666158dcf0221bd60052dd19a9a153a8e0b5ab87124a62597004d8b'
            },
          ),
        ) {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
      ),
    );
  }
}