
import 'package:cinefolk/features/users/data/users_repo_impl.dart';
class AddUser {
  final UsersRepoImpl repository;

  AddUser(this.repository);

  Future<void> call(String firstName, String lastName, String? job) {
    return repository.addUser(firstName, lastName, job);
  }
}