import 'package:cinefolk/core/services/connectivity_service.dart';
import 'package:cinefolk/features/movies/data/data_source/local/daos/movies_dao.dart';
import 'package:cinefolk/features/movies/data/data_source/remote/movies_remote_data_source.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_entity.dart';
import 'package:cinefolk/features/movies/domain/repositories/movies_repository.dart';

class MoviesRepoImplementation implements MoviesRepository {
  final MoviesDao _moviesDao;
  final MoviesRemoteDataSource _moviesRemoteDataSource;
  final ConnectivityService _connectivityService;

  MoviesRepoImplementation(
    this._connectivityService,
    this._moviesDao,
    this._moviesRemoteDataSource,
  );

  int _currentPage = 1;
  int _totalPages = 1;

  @override
  Future<void> fetchMovies() async {
    if (_currentPage > _totalPages) return;
    try {
      if (await _connectivityService.isInternetConnected()) {
        final (movies, totalPages) = await _moviesRemoteDataSource.fetchMovies(
          _currentPage,
        );

        _totalPages = totalPages;
        await _moviesDao.insertOrUpdateMovies(movies.movies);

        _currentPage++;
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Stream<List<MovieEntity>> watchMovies() {
    return _moviesDao.watchMovies().map(
      (list) => list.map((element) {
        return MovieEntity(
          id: element.id,
          title: element.title,
          overview: element.overview ?? '',
          voteAverage: element.voteAverage ?? 0,
          posterPath: element.posterPath
        );
      }).toList(),
    );
  }
}
