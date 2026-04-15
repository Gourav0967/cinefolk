import 'package:cinefolk/core/network/movies_api_service.dart';
import 'package:cinefolk/core/network/movies_dio_client.dart';
import 'package:cinefolk/features/movies/data/data_source/remote/movies_remote_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final moviesDioClient = Provider((ref){
  return MoviesDioClinet();
});

final moviesApiService =  Provider((ref){
  return MoviesApiService(ref.read(moviesDioClient));
});

final moviesApiServiceProvider = Provider((ref){
  return MoviesRemoteDataSource(ref.read(moviesApiService));
});