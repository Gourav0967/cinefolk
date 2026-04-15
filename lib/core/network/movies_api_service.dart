import 'package:cinefolk/core/network/movies_dio_client.dart';

class MoviesApiService {
  final MoviesDioClinet _dioClient;
  const MoviesApiService(this._dioClient);

  Future<Map<String, dynamic>> getMoviesPaged(int pageNo) async {
    final response = await _dioClient.dio.get(
      "/3/trending/movie/day",
      queryParameters: {
        "language": "en-US",
        "page": pageNo,
        "api_key": "aeb6834d0111319dd826ec2b08a87f5f",
      },
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception("Failed to fetch Movies");
    }
  }
    Future<Map<String, dynamic>> getMovieDetails(int movieId) async {
    final response = await _dioClient.dio.get(
      "/3/movie/$movieId",
      queryParameters: {
        "api_key": "aeb6834d0111319dd826ec2b08a87f5f",
      },
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception("Failed to fetch Movie Details");
    }
  }
}
