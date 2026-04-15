import 'package:cinefolk/features/movies/data/repositories/movies_repo_implementation.dart';

class FetchMovies {
  final MoviesRepoImplementation _moviesRepoImplementation;
  FetchMovies(this._moviesRepoImplementation);
  Future<void> call(){
    return _moviesRepoImplementation.fetchMovies();
  }
}