import 'package:cinefolk/features/movies/domain/entities/movie_details_entity.dart';

abstract class MovieDetailsRepository {
  Future<void> fetchMovieDetails(int movieId);
  Future<MovieDetailsEntity?> getMovieDetails(int movieId);
}