import 'package:cinefolk/database/database_providers.dart';
import 'package:cinefolk/features/movies/data/repositories/movies_repo_implementation.dart';
import 'package:cinefolk/features/movies/domain/use_cases.dart/fetch_movies.dart';
import 'package:cinefolk/features/movies/domain/use_cases.dart/watch_movies.dart';
import 'package:cinefolk/features/movies/presentation/providers/movies_api_service_provider.dart';
import 'package:cinefolk/features/users/presentation/providers/connectivity_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final moviesProvider = Provider((ref){
  final connectivity = ref.read(connectivityProvider);
  final moviesDao = ref.read(moviesDaoProvider);
  final movieRemote = ref.read(moviesApiServiceProvider);
  return MoviesRepoImplementation(connectivity, moviesDao, movieRemote);
});

final fetchMoviesProvider = Provider((ref)=>FetchMovies(ref.read(moviesProvider)));

final watchMoviesProvider = Provider((ref){
  return WatchMovies(ref.watch(moviesProvider));
});