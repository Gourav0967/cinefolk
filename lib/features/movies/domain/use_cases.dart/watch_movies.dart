import 'package:cinefolk/features/movies/data/repositories/movies_repo_implementation.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_entity.dart';

class WatchMovies {
  final MoviesRepoImplementation _moviesRepoImplementation;
  WatchMovies(this._moviesRepoImplementation);

  Stream<List<MovieEntity>> call(){
    return _moviesRepoImplementation.watchMovies();
  }
}