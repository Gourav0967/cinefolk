

import 'package:cinefolk/features/users/data/users_repo_impl.dart';
import 'package:cinefolk/features/users/domain/users_entity.dart';

class WatchUsers {
  final UsersRepoImpl repository;

  WatchUsers(this.repository);

  Stream<List<UserEntity>> call() {
    return repository.watchUsers();
  }
}