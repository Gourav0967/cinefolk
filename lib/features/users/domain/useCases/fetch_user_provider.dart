import 'package:cinefolk/features/users/data/users_repo_impl.dart';

class FetchUserProvider {
  final UsersRepoImpl  _usersRepoImpl;
  const FetchUserProvider(this._usersRepoImpl);

  Future<void> call(){
    print("Fetch Users");
    return _usersRepoImpl.fetchUsers();
  }
}