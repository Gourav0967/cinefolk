import 'package:cinefolk/core/network/movies_api_service.dart';
import 'package:cinefolk/features/movies/data/models/movie_details_model.dart';

class MovieDetailsRemoteDataSource  {
  final MoviesApiService _apiService;
  const MovieDetailsRemoteDataSource(this._apiService);

  Future<MovieDetailsModel> fetchMovieDetails(int movieId) async {
    final response = await _apiService.
    getMovieDetails(movieId);
 
    final movies = MovieDetailsModel.fromJson(response);
    return movies;
  }
}