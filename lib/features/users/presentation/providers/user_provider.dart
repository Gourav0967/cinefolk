import 'package:cinefolk/database/database_providers.dart';
import 'package:cinefolk/features/users/data/users_repo_impl.dart';
import 'package:cinefolk/features/users/domain/useCases/add_user.dart';
import 'package:cinefolk/features/users/domain/useCases/delete_user.dart';
import 'package:cinefolk/features/users/domain/useCases/fetch_user_provider.dart';
import 'package:cinefolk/features/users/domain/useCases/watch_user.dart';
import 'package:cinefolk/features/users/presentation/providers/connectivity_provider.dart';
import 'package:cinefolk/features/users/presentation/providers/user_api_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userRepositoryProvider = Provider((ref){
final dao = ref.read(usersDaoProvider);
final remote = ref.read(userRemoteRepositoryProvider);
final connectivity = ref.read(connectivityProvider);
return UsersRepoImpl(dao: dao,remote: remote, connectivity: connectivity);
});

final userRemoteRepoImpl = Provider((ref){
  final dao = ref.read(usersDaoProvider);
final remote = ref.read(userRemoteRepositoryProvider);
final connectivity = ref.read(connectivityProvider);
  return UsersRepoImpl(dao: dao, remote: remote, connectivity: connectivity);
});
final addUserProvider = Provider((ref){
  return AddUser(ref.read(userRepositoryProvider));
});

final watchUserProvider = Provider((ref){
  return WatchUsers(ref.read(userRepositoryProvider));
});

final deleteUserProvider = Provider((ref){
return DeleteUser(ref.read(userRepositoryProvider));
});

final fetchUserProvider = Provider((ref){
 final userRemoteImpl = ref.read(userRemoteRepoImpl);
  return FetchUserProvider(userRemoteImpl);
});
final refreshProvider = StateProvider<int>((ref) => 0);