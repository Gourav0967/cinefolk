import 'package:cinefolk/features/movies/domain/entities/movie_entity.dart';

abstract class MoviesRepository {
 Future<void> fetchMovies();

  Stream<List<MovieEntity>> watchMovies();
}