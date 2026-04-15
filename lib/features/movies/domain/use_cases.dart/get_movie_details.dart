import 'package:cinefolk/features/movies/data/repositories/movie_details_repo_implementaion.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_details_entity.dart';

class GetMovieDetails {
  final MovieDetailsRepoImplementaion _movieDetailsRepoImplementaion;
  const GetMovieDetails(this._movieDetailsRepoImplementaion);

  Future<MovieDetailsEntity?> call(int movieId) {
    return _movieDetailsRepoImplementaion.getMovieDetails(movieId);
  }
}