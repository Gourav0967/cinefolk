import 'package:cinefolk/database/database_providers.dart';
import 'package:cinefolk/features/movies/data/repositories/movie_details_repo_implementaion.dart';
import 'package:cinefolk/features/movies/domain/entities/movie_details_entity.dart';
import 'package:cinefolk/features/movies/domain/use_cases.dart/fetch_movie_details.dart';
import 'package:cinefolk/features/movies/domain/use_cases.dart/get_movie_details.dart';
import 'package:cinefolk/features/movies/presentation/providers/movie_details_api_service_provider.dart';
import 'package:cinefolk/features/users/presentation/providers/connectivity_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieDetailsProvider = Provider((ref){
  final connectivityService = ref.read(connectivityProvider);
  final moviesRemoteDataSource = ref.read(movieDetailsRemoteImpl);
  final movieDetailsDao = ref.read(movieDetailsDaoProvider);
  return MovieDetailsRepoImplementaion(connectivityService, movieDetailsDao, moviesRemoteDataSource);
});

final fetchMovieDetailsProvider = Provider((ref){
  return FetchMovieDetails(ref.read(movieDetailsProvider));
});

final getMovieDetailsProvider = Provider((ref){
  return GetMovieDetails(ref.read(movieDetailsProvider));
});
final movieDetailsFutureProvider =
    FutureProvider.family<MovieDetailsEntity?, int>((ref, movieId) async {
  final fetch = ref.read(fetchMovieDetailsProvider);
  final get = ref.read(getMovieDetailsProvider);

  await fetch(movieId);

  return get(movieId);
});