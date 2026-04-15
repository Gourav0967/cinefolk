import 'package:cinefolk/core/network/users_dio_client.dart';
import 'package:cinefolk/core/network/user_api_service.dart';
import 'package:cinefolk/features/users/data/data_sources/remote/users_remote_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
final dioProvider  = Provider((ref){
  return UsersDioClinet();
});

final userApiService = Provider((ref){
  return UserApiService(ref.read(dioProvider));
});

final userRemoteRepositoryProvider = Provider((ref){
  return UsersRemoteDataSource(ref.read(userApiService));
});