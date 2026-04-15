import 'package:cinefolk/core/services/connectivity_service.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/movie_details_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/remote/movie_details_remote.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_details_entity.dart';
import 'package:cinefolk/features/movies/domain/repositories/movie_details_repository.dart';

class MovieDetailsRepoImplementaion implements MovieDetailsRepository {
  final ConnectivityService _connectivityService;
  final MovieDetailsDao _movieDetailsDao;
  final MovieDetailsRemoteDataSource _remoteDataSource;
  MovieDetailsRepoImplementaion(
    this._connectivityService,
    this._movieDetailsDao,
    this._remoteDataSource,
  );
  @override
  Future<void> fetchMovieDetails(int movieId) async {
    try {
      if (await _connectivityService.isInternetConnected()) {
        final movieDetails = await _remoteDataSource.fetchMovieDetails(movieId);
        await _movieDetailsDao.insertOrUpdateMovieDetails(movieDetails);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<MovieDetailsEntity?> getMovieDetails(int movieId)async{
    return  _movieDetailsDao.getMovieDetails(movieId);
  }


}
