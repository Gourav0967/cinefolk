import 'package:cinefolk/core/network/movies_api_service.dart';
import 'package:cinefolk/features/movies/data/models/movies_response_model.dart';

class MoviesRemoteDataSource  {
  final MoviesApiService _apiService;
  const MoviesRemoteDataSource(this._apiService);

  Future<(MoviesResponseModel, int totalPages)> fetchMovies(int page) async {
    final response = await _apiService
    .getMoviesPaged(page);
 
    final movies = MoviesResponseModel.fromJson(response);

    final totalPages = movies.totalPages;

    return (movies, totalPages);
  }
}