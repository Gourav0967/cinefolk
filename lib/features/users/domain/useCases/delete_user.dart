import 'package:cinefolk/features/users/data/users_repo_impl.dart';

class  DeleteUser {
  final UsersRepoImpl repository;
  const DeleteUser(this.repository);
  Future<void> call(int id){
    return repository.deleteUser(id);
  }
}