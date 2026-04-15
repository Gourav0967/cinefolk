import 'package:dio/dio.dart';

class MoviesDioClinet {
  final Dio dio;

  MoviesDioClinet()
      : dio = Dio(
          BaseOptions(
            baseUrl: "https://api.themoviedb.org",
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              "Content-Type": "application/json",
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