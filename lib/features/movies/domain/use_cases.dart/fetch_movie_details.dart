import 'package:cinefolk/features/movies/data/repositories/movie_details_repo_implementaion.dart';

class FetchMovieDetails {
  final MovieDetailsRepoImplementaion _movieDetailsRepoImplementaion;
  const FetchMovieDetails(this._movieDetailsRepoImplementaion);

  Future<void> call(int movieId){
    return _movieDetailsRepoImplementaion.fetchMovieDetails(movieId);
  }
}