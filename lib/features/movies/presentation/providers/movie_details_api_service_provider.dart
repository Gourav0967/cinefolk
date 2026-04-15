import 'package:cinefolk/features/movies/data/data_source/remote/movie_details_remote.dart';
import 'package:cinefolk/features/movies/presentation/providers/movies_api_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final movieDetailsRemoteImpl = Provider((ref){
  return MovieDetailsRemoteDataSource(ref.read(moviesApiService));
});